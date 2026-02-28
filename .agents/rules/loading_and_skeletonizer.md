---
description: Ensure all primary loading states utilize the Skeletonizer package for consistent shimmer effects instead of generic progress indicators.
priority: High
---

# Rule 13: Loading States & Skeletonizer

When building UI that relies on asynchronous data (e.g., API fetching, database queries), you MUST use the `Skeletonizer` package to provide a smooth, modern shimmer loading effect rather than generic circular spinners.

## Core Directives

### 1. No Generic Spinners for Core Content
- **Rule (Content Shimmer)**: Do NOT use `CircularProgressIndicator` or `LinearProgressIndicator` in the center of a page when loading the primary content (lists, profiles, dashboards). 
- **Rule (Buttons)**: Generic circular spinners are strictly reserved for small, localized interactions (like the `isLoading` property on an `AtomButton` during a form submission).
- **Mandatory**: For page content loading, always wrap the generated UI layout or section in the `Skeletonizer` widget.

### 2. Implementation Strategy (.watch vs .select)
- To trigger the skeleton state, read the `isLoading` property from the relevant BLoC state or a local `isLoading` getter from the Cubit.
- To prevent unnecessary full-screen rebuilds, wrap the skeletonized section in a localized `Builder`.
- **Example**:
  ```dart
  Builder(
    builder: (context) {
      final state = context.watch<ProfileBloc>().state;

      return Skeletonizer(
        enabled: state.isLoading,
        child: ProfileContentWidget(profile: state.data), 
      );
    }
  )
  ```

### 3. Dummy Data for Skeletons
- `Skeletonizer` works by painting a shimmer over an existing rendered widget tree. If the actual data is `null` or an empty list `[]` during the initial loading phase, you MUST provide "dummy" or "mock" data to the widget tree so `Skeletonizer` has a layout structure to render the shimmer over.
- **Example**:
  ```dart
  // If state data is null, provide a static fallback so the Skeletonizer can paint the structure
  final profileData = state.data ?? ProfileEntity.dummy(); 
  
  return Skeletonizer(
    enabled: state.isLoading,
    child: ProfileHeader(profile: profileData),
  );
  ```

### 4. Granular Skeleton Wrapping
- If a screen has multiple independent API layers (e.g., a header profile API that loads in 1 second, and a list API that loads in 3 seconds), wrap each specific `_section.dart` in its own independent `Skeletonizer` controlled by its respective BLoC's loading state. 
- Do NOT wrap the entire `Scaffold` globally if sections load independently. This allows parts of the UI to paint immediately while other parts shimmer.
