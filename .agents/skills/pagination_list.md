---
name: Pagination List
description: Builds a paginated list screen using the project's PagingController in a Cubit, with infinite scroll, skeleton loading, and all error/empty states.
references:
  - .agents/rules/cubit_and_state_management.md
last_verified: 2026-02-23
---

# Skill: Pagination List

This skill guides you through building a fully paginated list screen using the project's existing `ListViewPagination` widget and `PagingController`, with state management handled inside a Cubit following **Rule 12 (Cubit & State Management)**.

## Context
Use this skill when:
- The USER asks "Create a paginated list for X", "Add infinite scroll to Y", or "Show a list that loads more items on scroll."
- The data comes from a BLoC API call that returns a list with pagination metadata.

## Key Components

| Component | Location | Purpose |
|---|---|---|
| `PagingController<T>` | `core/components/support/pagination/models/paging_controller.dart` | ValueNotifier that manages page state, items, loading, and errors |
| `PagingState<T>` | `core/components/support/pagination/models/paging_state.dart` | Immutable state: `page`, `isLastPage`, `isLoading`, `items`, `error` |
| `PaginationBuilderDelegate<T>` | `core/components/support/pagination/models/pagination_builder_delegate.dart` | Configures builders for item, loading, empty, error, and end-of-list states |
| `ListViewPagination<T>` | `core/components/support/pagination/list_view_pagination.dart` | The pagination ListView widget |
| `GridViewPagination<T>` | `core/components/support/pagination/grid_view_pagination.dart` | The pagination GridView widget |
| `CustomScrollListViewPagination<T>` | `core/components/support/pagination/custom_scroll_list_view_pagination.dart` | Sliver-based paginated ListView inside a `CustomScrollView` |
| `CustomScrollGridViewPagination<T>` | `core/components/support/pagination/custom_scroll_grid_view_pagination.dart` | Sliver-based paginated GridView inside a `CustomScrollView` |

## Execution Steps

### 1. Define the PagingController in the Cubit

The `PagingController` is a **non-reactive variable** (it's a `ValueNotifier`, not part of Equatable state). Per Rule 12, it goes directly inside the Cubit class:

```dart
class ProductCubit extends MorphemeCubit<ProductState> {
  ProductCubit({required this.getProductsBloc}) : super(const ProductState());

  // 1. Constructor — injected BLoCs
  final GetProductsBloc getProductsBloc;

  // 2. Variables — non-reactive controllers
  final pagingController = PagingController<ProductEntity>();

  // 3. Lifecycle
  @override
  void dispose() {
    pagingController.dispose();
    super.dispose();
  }
}
```

### 2. Create the Fetch Method

Add a `fetch` method (Rule 12 §7) that dispatches the BLoC event with the current page:

```dart
  // 7. API Triggers
  void fetchProducts(int page) {
    getProductsBloc.add(
      GetProductsEvent(body: GetProductsBody(page: page, limit: 10)),
    );
  }
```

### 3. Create the BLoC Listener

Add a `listener` method (Rule 12 §8) that feeds results into the `PagingController`:

```dart
  // 8. API Listeners
  void listenerGetProducts(BuildContext context, GetProductsState state) {
    state.when(
      onFailed: (state) {
        pagingController.setError(state.failure.errorMessage(context));
      },
      onSuccess: (state) {
        final items = state.data.products; // List<ProductEntity>
        final isLastPage = state.data.currentPage >= state.data.totalPages;

        if (isLastPage) {
          pagingController.appendLastItems(items);
        } else {
          pagingController.appendItems(items);
        }
      },
    );
  }
```

**Key PagingController Methods:**
- `appendItems(items)` — appends items and increments page counter
- `appendLastItems(items)` — appends items and marks `isLastPage = true`
- `setError(error)` — sets error state, stops loading
- `reset()` — clears all items and resets to page 1
- `setLoading()` — triggers loading state

### 4. Register BLoC Providers and Listeners

Wire the BLoC into the Cubit's `blocProviders` and `blocListeners`:

```dart
  // 4. BLoC Providers & Listeners
  @override
  List<BlocProvider> blocProviders(BuildContext context) => [
    BlocProvider<GetProductsBloc>(create: (context) => getProductsBloc),
  ];

  @override
  List<BlocListener> blocListeners(BuildContext context) => [
    BlocListener<GetProductsBloc, GetProductsState>(
      listener: listenerGetProducts,
    ),
  ];
```

### 5. Build the UI with ListViewPagination

In the page's widget tree, use `ListViewPagination` with the Cubit's `pagingController`:

```dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text('Products')),
    body: ListViewPagination<ProductEntity>(
      pagingController: context.read<ProductCubit>().pagingController,
      onPagingLoad: (page) => context.read<ProductCubit>().fetchProducts(page: page),
      onRefresh: () async => context.read<ProductCubit>().pagingController.reset(),
      firstLoadingLenght: 5, // Number of skeleton items
      paginationBuilderDelegate: PaginationBuilderDelegate<ProductEntity>(
        // Required: builds each list item
        builder: (context, item, index) => ProductCard(product: item),

        // Optional: skeleton loading for first load (wraps with Skeletonizer)
        firstLoadingBuilder: (context) => const ProductCard.loading(),

        // Optional: loading indicator at the bottom during pagination
        loadingBuilder: (context) => const Padding(
          padding: EdgeInsets.all(16),
          child: Center(child: CircularProgressIndicator()),
        ),

        // Optional: empty state
        emptyBuilder: (context) => const MoleculeEmptyState(),

        // Optional: error on first load
        errorBuilder: (context, error) => Center(
          child: Text('Error: $error'),
        ),

        // Optional: error during pagination (shows retry icon)
        errorPagingBuilder: (context, error) => Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: IconButton(
              onPressed: () => context.read<ProductCubit>().fetchProducts(
                page: context.read<ProductCubit>().pagingController.value.page,
              ),
              icon: const Icon(Icons.refresh),
            ),
          ),
        ),

        // Optional: end of list indicator
        endOfListBuilder: (context) => const Padding(
          padding: EdgeInsets.all(16),
          child: Center(child: Text('No more items')),
        ),
      ),
    ),
  );
}
```

### 6. Pull-to-Refresh

Pull-to-refresh is **built into** `ListViewPagination` via the `onRefresh` callback. When called, `pagingController.reset()` clears items and resets to page 1, which automatically triggers a fresh `onPagingLoad(1)`.

```dart
onRefresh: () async => cubit.pagingController.reset(),
```

Set `canRefresh: false` to disable pull-to-refresh.

## GridView Variant

For grid layouts, use `GridViewPagination<T>` with the same controller pattern. It accepts the same parameters plus `crossAxisCount`, `mainAxisSpacing`, `crossAxisSpacing`, and `childAspectRatio`.

## CustomScrollView Variants

When you need to **compose custom slivers** alongside the paginated list (e.g., a pinned header, a search bar as `SliverAppBar`, or mixing multiple sliver sections), use the CustomScrollView variants instead of the standard ones.

### When to Use

| Use Case | Widget |
|---|---|
| Simple standalone list | `ListViewPagination` |
| Simple standalone grid | `GridViewPagination` |
| List + pinned header / SliverAppBar / extra slivers | `CustomScrollListViewPagination` |
| Grid + pinned header / SliverAppBar / extra slivers | `CustomScrollGridViewPagination` |

### CustomScrollListViewPagination

Wraps a `SliverList` inside a `CustomScrollView`. The key difference is the **`slivers`** parameter — any widgets passed here are rendered **above** the paginated list:

```dart
CustomScrollListViewPagination<ProductEntity>(
  pagingController: cubit.pagingController,
  onPagingLoad: (page) => cubit.fetchProducts(page),
  onRefresh: () async => cubit.pagingController.reset(),
  contentPadding: const EdgeInsets.all(16), // Note: contentPadding, not padding
  firstLoadingLenght: 5,
  slivers: [
    // Custom slivers rendered ABOVE the paginated list
    SliverAppBar(
      pinned: true,
      title: const Text('Products'),
    ),
    const SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: AtomSearch(hintText: 'Search...'),
      ),
    ),
  ],
  separatorBuilder: (context, index) => const Divider(),
  paginationBuilderDelegate: PaginationBuilderDelegate<ProductEntity>(
    builder: (context, item, index) => ProductCard(product: item),
    firstLoadingBuilder: (context) => const ProductCard.loading(),
    emptyBuilder: (context) => const MoleculeEmptyState(),
  ),
)
```

### CustomScrollGridViewPagination

Uses the **named constructor `.count`** and wraps a `SliverGrid` inside a `CustomScrollView`:

```dart
CustomScrollGridViewPagination<ProductEntity>.count(
  pagingController: cubit.pagingController,
  onPagingLoad: (page) => cubit.fetchProducts(page),
  onRefresh: () async => cubit.pagingController.reset(),
  crossAxisCount: 2,
  mainAxisSpacing: 8,
  crossAxisSpacing: 8,
  childAspectRatio: 0.75,
  contentPadding: const EdgeInsets.all(16),
  firstLoadingLenght: 4,
  slivers: [
    SliverAppBar(
      pinned: true,
      title: const Text('Gallery'),
    ),
  ],
  paginationBuilderDelegate: PaginationBuilderDelegate<ProductEntity>(
    builder: (context, item, index) => ProductGridCard(product: item),
    firstLoadingBuilder: (context) => const ProductGridCard.loading(),
    emptyBuilder: (context) => const MoleculeEmptyState(),
  ),
)
```

### Key Differences from Standard Variants

| Property | Standard (`ListViewPagination`) | CustomScroll (`CustomScrollListViewPagination`) |
|---|---|---|
| Extra slivers | ❌ Not supported | ✅ `slivers: [...]` rendered above the list |
| Padding | `padding` | `contentPadding` |
| Internal widget | `ListView.builder` | `CustomScrollView` + `SliverList.builder` |
| State builders | Returns `Widget` | Returns `Sliver` widgets (e.g., `SliverFillRemaining`) |

## Advanced: Updating / Removing Items

The `PagingController` supports in-place item manipulation without re-fetching:

```dart
// Update a specific item (e.g., after editing)
cubit.pagingController.updateItem(
  oldItem: existingProduct, 
  newItem: updatedProduct,
);

// Remove a specific item (e.g., after deleting)
cubit.pagingController.removeItem(item: deletedProduct);

// Insert at beginning (e.g., after creating)
cubit.pagingController.insertItemAtFirst(newProduct);

// Insert at end
cubit.pagingController.insertItemAtLast(newProduct);
```

## Auto-Scroll Trigger

`ListViewPagination` automatically triggers `onPagingLoad` when the user scrolls past **80%** of the list height. No manual scroll listener is needed.
