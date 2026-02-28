---
name: Search Filter
description: Adds debounced search and multi-filter UI to a paginated list, with Cubit state management and PagingController integration.
references:
  - .agents/rules/cubit_and_state_management.md
  - .agents/rules/page_widget_layouting.md
last_verified: 2026-02-23
---

# Skill: Search Filter

This skill guides you through adding debounced search and filter capabilities to a paginated list screen. It uses the project's `AtomSearch` widget, `Debouncer` utility, `PagingController`, and Cubit pattern per **Rule 12 (Cubit & State Management)**.

## Context
Use this skill when:
- The USER asks "Add search to this list", "Filter the list by category", or "Add a search bar with filters."
- The list already uses or will use `ListViewPagination` / `GridViewPagination`.

## Prerequisites
- The Pagination List skill should already be set up (see `pagination_list.md`).
- The API supports `search` / `filter` query parameters.

## Key Components

| Component | Location | Purpose |
|---|---|---|
| `Debouncer` | `core/utils/debouncer.dart` | Timer-based debouncing with `run(action)` and `close()` |
| `AtomSearch` | `core/components/atoms/atom_search.dart` | Styled search input with `onChanged` callback |
| `PagingController<T>` | `core/components/support/pagination/models/paging_controller.dart` | Manages paginated list state |

## Execution Steps

### 1. Add Search and Filter State

Define the search query and active filters in the Cubit's **Equatable state** (Rule 12 §1):

```dart
class ProductState extends Equatable {
  const ProductState({
    this.searchQuery = '',
    this.selectedCategory,
    this.selectedSortBy = 'newest',
  });

  final String searchQuery;
  final String? selectedCategory;
  final String selectedSortBy;

  ProductState copyWith({
    String? searchQuery,
    String? selectedCategory,
    String? selectedSortBy,
  }) {
    return ProductState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedSortBy: selectedSortBy ?? this.selectedSortBy,
    );
  }

  @override
  List<Object?> get props => [searchQuery, selectedCategory, selectedSortBy];
}
```

### 2. Define Non-Reactive Controllers in the Cubit

`Debouncer` and `PagingController` are **non-reactive variables** (Rule 12 §2A). Define them directly in the Cubit. Do NOT add a `TextEditingController` — rely on `AtomSearch.onChanged` directly:

```dart
class ProductCubit extends MorphemeCubit<ProductState> {
  ProductCubit({required this.getProductsBloc}) : super(const ProductState());

  // 1. Constructor
  final GetProductsBloc getProductsBloc;

  // 2. Variables — non-reactive
  final pagingController = PagingController<ProductEntity>();
  final _debouncer = Debouncer(milliseconds: 500);

  // 3. Lifecycle
  @override
  void dispose() {
    pagingController.dispose();
    _debouncer.close();
    super.dispose();
  }
}
```

### 3. Implement Debounced Search

Add a UI action method (Rule 12 §5) using the project's `Debouncer`. The `onChanged` value from `AtomSearch` is passed directly — no controller needed:

```dart
  // 5. UI Action Methods
  void onSearchChanged(BuildContext context, String query) {
    _debouncer.run(() {
      emit(state.copyWith(searchQuery: query));
      _resetAndFetch();
    });
  }
```

### 4. Implement Filter Actions

Each filter change resets the pagination and re-fetches:

```dart
  void onCategoryChanged(BuildContext context, String? category) {
    emit(state.copyWith(selectedCategory: category));
    _resetAndFetch();
  }

  void onSortByChanged(BuildContext context, String sortBy) {
    emit(state.copyWith(selectedSortBy: sortBy));
    _resetAndFetch();
  }

  void onClearFilters(BuildContext context) {
    emit(const ProductState()); // Reset to defaults
    _resetAndFetch();
  }
```

### 5. Wire Reset + Fetch

Create a private helper that resets the `PagingController` (clears items, page → 1) which automatically triggers a fresh load:

```dart
  // 6. Other Logic
  void _resetAndFetch() {
    pagingController.reset();
  }
```

### 6. Pass Search/Filter Params to the API

Update the `fetch` method to include the current search query and filters from state:

```dart
  // 7. API Triggers
  void fetchProducts(int page) {
    getProductsBloc.add(
      GetProductsEvent(
        body: GetProductsBody(
          page: page,
          limit: 10,
          search: state.searchQuery.isEmpty ? null : state.searchQuery,
          category: state.selectedCategory,
          sortBy: state.selectedSortBy,
        ),
      ),
    );
  }
```

### 7. Build the UI (Rule 11 — Page & Widget Layouting)

**Do NOT build the full UI yourself.** Instead, follow **Rule 11**:

1. **Ask the USER** what sections they need on the screen (e.g., search bar, filter chips, list area).
2. **The Page** (`pages/product_page.dart`) acts as the **orchestrator** — it returns a `Scaffold` whose `body` is a layout container (`Column`) that composes the Sections.
3. **Each section** must be extracted into its own `_section.dart` file inside `widgets/`:
   - `search_section.dart` — Contains the `AtomSearch` widget with `onChanged`
   - `filter_section.dart` — Contains filter chips/dropdowns
   - `product_list_section.dart` — Contains the `ListViewPagination`

4. **Use `context.select`** to read specific state fields, avoiding full-screen rebuilds:
   ```dart
   // Inside filter_section.dart — only rebuilds when selectedCategory changes
   final selectedCategory = context.select(
     (ProductCubit cubit) => cubit.state.selectedCategory,
   );
   ```

5. **Use `context.read`** for triggering actions:
   ```dart
   AtomSearch(
     hintText: 'Search products...',
     onChanged: (query) => context.read<ProductCubit>().onSearchChanged(context, query),
   )
   ```

6. **Spacing** between Sections is controlled at the Page level using `AtomSpacing` or `ConstantSizes`.

## Debounce Timing

The project's `Debouncer` defaults to **1000ms**. Override via constructor:
- `Debouncer(milliseconds: 300)` — Fast local filtering
- `Debouncer(milliseconds: 500)` — Standard API search (recommended)
- `Debouncer(milliseconds: 800)` — Expensive/slow API endpoints

## Search Without Pagination (Local Filtering)

If the search is local (no API), filter the existing `PagingController` items directly:

```dart
void onSearchChanged(BuildContext context, String query) {
  _debouncer.run(() {
    emit(state.copyWith(searchQuery: query));
    final filtered = _allItems
        .where((item) => item.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    pagingController.replaceItems(items: filtered, isLastPage: true);
  });
}
```
