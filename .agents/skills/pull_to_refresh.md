---
name: Pull to Refresh
description: Adds pull-to-refresh to non-paginated screens using AtomRefreshIndicator and Cubit, with skeleton/loading state handling.
references:
  - .agents/rules/cubit_and_state_management.md
last_verified: 2026-02-23
---

# Skill: Pull to Refresh

This skill guides you through adding pull-to-refresh to **non-paginated** screens using the project's `AtomRefreshIndicator` and Cubit pattern per **Rule 12 (Cubit & State Management)**.

> **Note:** For paginated lists, pull-to-refresh is already built into `ListViewPagination` / `GridViewPagination` via `pagingController.reset()`. See the `pagination_list.md` skill instead.

## Context
Use this skill when:
- The USER asks "Add pull-to-refresh to this page", "Let users swipe down to reload."
- The screen displays data from a BLoC API call that is **not paginated** (e.g., a detail page, dashboard, profile).

## Key Component

| Component | Location | Purpose |
|---|---|---|
| `AtomRefreshIndicator` | `core/components/atoms/atom_refresh_indicator.dart` | Pull-to-refresh wrapper with scrollable/non-scrollable child support |

### AtomRefreshIndicator Parameters

| Parameter | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget` | required | The content to wrap |
| `onRefresh` | `Future<void> Function()` | required | Callback triggered on pull-to-refresh |
| `canRefresh` | `bool` | `true` | Set `false` to disable pull-to-refresh |
| `isChildScrollable` | `bool` | `true` | Set `false` if child is NOT scrollable (e.g., a `Column`) |

## Execution Steps

### 1. Add Refresh Method in the Cubit

Add a UI action method (Rule 12 §5) that re-dispatches the BLoC event:

```dart
class DashboardCubit extends MorphemeCubit<DashboardState> {
  DashboardCubit({required this.getDashboardBloc})
      : super(const DashboardState());

  final GetDashboardBloc getDashboardBloc;

  // 3. Lifecycle
  @override
  void initState(BuildContext context) {
    super.initState(context);
    fetchDashboard();
  }

  // 5. UI Action Methods
  Future<void> onRefresh(BuildContext context) async {
    fetchDashboard();
  }

  // 7. API Triggers
  void fetchDashboard() {
    getDashboardBloc.add(const GetDashboardEvent());
  }
}
```

### 2. Wrap with AtomRefreshIndicator

#### Case A: Scrollable Child (ListView, SingleChildScrollView, etc.)

If the page body already scrolls, set `isChildScrollable: true` (default):

```dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text('Dashboard')),
    body: AtomRefreshIndicator(
      onRefresh: () => context.read<DashboardCubit>().onRefresh(context),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(ConstantSizes.defaultPadding),
        child: Column(
          children: [
            SummarySection(),
            AtomSpacing.vertical16(),
            RecentActivitySection(),
          ],
        ),
      ),
    ),
  );
}
```

> **Important:** Use `AlwaysScrollableScrollPhysics()` so the user can always pull to refresh, even when content doesn't fill the screen.

#### Case B: Non-Scrollable Child (Column, Center, Stack, etc.)

If the page body does NOT scroll, set `isChildScrollable: false`. The `AtomRefreshIndicator` will automatically wrap it in a `SingleChildScrollView`:

```dart
AtomRefreshIndicator(
  isChildScrollable: false,
  onRefresh: () => context.read<ProfileCubit>().onRefresh(context),
  child: Center(
    child: ProfileCard(user: user),
  ),
)
```

### 3. Handle Loading State During Refresh

Use the BLoC listener to track loading state. Show a subtle indicator (not a full-screen loader) since the `RefreshIndicator` spinner already shows:

```dart
  // 8. API Listeners
  void listenerGetDashboard(BuildContext context, GetDashboardState state) {
    state.when(
      onFailed: (state) {
        state.failure.showSnackbar(context);
      },
      onSuccess: (state) {
        emit(this.state.copyWith(dashboard: state.data));
      },
    );
  }
```

### 4. Disable Pull-to-Refresh Conditionally

Use the `canRefresh` parameter to disable refresh in certain states:

```dart
BlocBuilder<DashboardCubit, DashboardState>(
  builder: (context, state) {
    return AtomRefreshIndicator(
      canRefresh: !state.isLoading, // Disable while loading
      onRefresh: () => context.read<DashboardCubit>().onRefresh(context),
      child: ...,
    );
  },
)
```

## Combining with Skeletonizer

For a premium first-load experience, combine `AtomRefreshIndicator` with `Skeletonizer`:

```dart
BlocBuilder<DashboardCubit, DashboardState>(
  builder: (context, state) {
    return AtomRefreshIndicator(
      onRefresh: () => context.read<DashboardCubit>().onRefresh(context),
      isChildScrollable: false,
      child: Skeletonizer(
        enabled: state.isFirstLoading,
        child: DashboardContent(data: state.dashboard),
      ),
    );
  },
)
```

- **First load**: `Skeletonizer` shows skeleton shimmer
- **Pull-to-refresh**: `RefreshIndicator` spinner shows at the top, content stays visible
