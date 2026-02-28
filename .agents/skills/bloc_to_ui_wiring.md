---
name: BLoC to UI Wiring
description: Connects generated BLoC API states to UI via MorphemeCubit — handling loading, error, and success with state.when(), context.select, and Builder pattern.
references:
  - .agents/rules/page_widget_layouting.md
  - .agents/rules/cubit_and_state_management.md
last_verified: 2026-02-23
---

# Skill: BLoC to UI Wiring

This skill governs connecting generated BLoC API states to the UI via `MorphemeCubit`.

For the mandatory architectural rules governing these actions (e.g., `context.select` performance, strict Cubit ordering, or UI section extraction), you **MUST** adhere to **Rule 11 (Page & Widget Layouting)** and **Rule 12 (Cubit & State Management)**.

## Context
Use this skill when:
- The USER asks "Wire this API to the UI", "Show loading while fetching", or "Handle API states on this page."
- A BLoC has been generated and needs to be consumed in a Cubit + Page.

## Architecture Overview

```
Generated BLoC (json2dart)
  ↓ emits Initial / Loading / Success / Failed states

MorphemeCubit
  ↓ registers BLoC in blocProviders
  ↓ listens via blocListeners
  ↓ listener uses state.when() to:
  ↓   - onSuccess: emit data to Cubit state
  ↓   - onFailed: show snackbar / emit error to state

Page / Section Widgets
  ↓ context.select() reads Cubit state fields (data, error)
  ↓ Builder + context.watch<Bloc>().state.isLoading for loading
```

---

## Step 1: Define the Cubit State

The Cubit state holds **only UI-facing success data** — **NOT loading or error**. Loading and error are read directly from the BLoC state in the UI.

```dart
part of 'profile_cubit.dart';

class ProfileStateCubit extends Equatable {
  const ProfileStateCubit({
    this.profile,
  });

  final ProfileEntity? profile;

  ProfileStateCubit copyWith({
    ProfileEntity? profile,
  }) {
    return ProfileStateCubit(
      profile: profile ?? this.profile,
    );
  }

  @override
  List<Object?> get props => [profile];
}
```

## Step 2: Wire BLoC in the Cubit

Follow the **Rule 12 ordering** strictly to map the BLoC to the Cubit:

```dart
class ProfileCubit extends MorphemeCubit<ProfileStateCubit> {
  ProfileCubit({required this.getProfileBloc})
      : super(const ProfileStateCubit());

  // 1. Constructor — injected BLoCs
  final GetProfileBloc getProfileBloc;

  // 3. Lifecycle
  @override
  void initState(BuildContext context) {
    super.initState(context);
    fetchProfile();
  }

  @override
  void dispose() {
    getProfileBloc.close();
    super.dispose();
  }

  // 4. BLoC Providers & Listeners
  @override
  List<BlocProvider> blocProviders(BuildContext context) => [
    BlocProvider<GetProfileBloc>.value(value: getProfileBloc),
  ];

  @override
  List<BlocListener> blocListeners(BuildContext context) => [
    BlocListener<GetProfileBloc, GetProfileState>(
      listener: listenerGetProfile,
    ),
  ];

  // 7. API Triggers
  void fetchProfile() {
    getProfileBloc.add(FetchGetProfile(GetProfileBody()));
  }

  // 8. API Listeners
  void listenerGetProfile(BuildContext context, GetProfileState state) {
    state.when(
      onFailed: (state) {
        state.failure.showSnackbar(context);
      },
      onSuccess: (state) {
        emit(this.state.copyWith(profile: state.data));
      },
    );
  }
}
```

---

## Step 3: Read State in UI

*See Rule 11 §3 for the strict performance rules determining when to use `.select` vs `.watch`.*

### Reading Success Data via `context.select`
```dart
// widgets/profile_header_section.dart
class ProfileHeaderSection extends StatelessWidget {
  const ProfileHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    // Reads from Cubit state
    final profile = context.select(
      (ProfileCubit cubit) => cubit.state.profile,
    );

    if (profile == null) return const SizedBox.shrink();

    return Column(
      children: [
        Text(profile.name),
        Text(profile.email),
      ],
    );
  }
}
```

### Loading State — Whole Section Skeleton
```dart
// widgets/profile_content_section.dart
class ProfileContentSection extends StatelessWidget {
  const ProfileContentSection({super.key});

  @override
  Widget build(BuildContext context) {
    // Reads loading directly from BLoC state
    final blocState = context.watch<GetProfileBloc>().state;

    return Skeletonizer(
      enabled: blocState.isLoading,
      child: ProfileCard(/* ... */),
    );
  }
}
```

### Loading State — Global Page Sweep
When the entire page requires skeletonization, wrap it once at the scrollable root:
```dart
// pages/profile_page.dart
@override
Widget build(BuildContext context) {
  final blocState = context.watch<GetProfileBloc>().state;

  return Scaffold(
    appBar: AppBar(title: Text(context.s.profile)),
    body: AtomRefreshIndicator(
      onRefresh: () async =>
          context.read<ProfileCubit>().fetchProfile(),
      isChildScrollable: false,
      child: Skeletonizer(
        enabled: blocState.isLoading,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(ConstantSizes.defaultPadding),
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              ProfileHeaderSection(),
              AtomSpacing.vertical16(),
              ProfileDetailSection(),
            ],
          ),
        ),
      ),
    ),
  );
}
```

### Target Loading — Specific Widget with `Builder`
To prevent rendering loops outside the skeleton tree:
```dart
Builder(
  builder: (context) {
    // Only this builder rebuilds
    final isLoading = context.watch<LoginBloc>().state.isLoading;
    return AtomButton.elevated(
      text: context.s.login,
      isLoading: isLoading,
      onPressed: () =>
          context.read<LoginCubit>().onLoginPressed(context),
    );
  },
)
```

### Error State Handing in UI
```dart
// widgets/error_section.dart
class ErrorSection extends StatelessWidget {
  const ErrorSection({super.key});

  @override
  Widget build(BuildContext context) {
    final blocState = context.watch<GetProfileBloc>().state;

    if (!blocState.isFailed) return const SizedBox.shrink();

    final failure = (blocState as GetProfileFailed).failure;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(failure.errorMessage(context)),
        AtomSpacing.vertical16(),
        AtomButton.elevated(
          text: context.s.retry,
          onPressed: () =>
              context.read<ProfileCubit>().fetchProfile(),
        ),
      ],
    );
  }
}
```

---

## Step 4: Page Orchestration

The root `build()` in the Page folder MUST only orchestrate the sections created above:
```dart
// pages/profile_page.dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: Text(context.s.profile)),
    body: AtomRefreshIndicator(
      onRefresh: () async =>
          context.read<ProfileCubit>().fetchProfile(),
      isChildScrollable: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(ConstantSizes.defaultPadding),
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            ProfileHeaderSection(),
            AtomSpacing.vertical16(),
            ProfileContentSection(),
            ErrorSection(),
          ],
        ),
      ),
    ),
  );
}
```

---

## Multiple BLoCs Pattern

When a Cubit manages multiple BLoCs (e.g., dashboard with profile + attendance):

```dart
class DashboardCubit extends MorphemeCubit<DashboardStateCubit> {
  DashboardCubit({
    required this.getProfileBloc,
    required this.getAttendanceBloc,
  }) : super(const DashboardStateCubit());

  final GetProfileBloc getProfileBloc;
  final GetAttendanceBloc getAttendanceBloc;

  @override
  List<BlocProvider> blocProviders(BuildContext context) => [
    BlocProvider<GetProfileBloc>.value(value: getProfileBloc),
    BlocProvider<GetAttendanceBloc>.value(value: getAttendanceBloc),
  ];

  @override
  List<BlocListener> blocListeners(BuildContext context) => [
    BlocListener<GetProfileBloc, GetProfileState>(
      listener: listenerGetProfile,
    ),
    BlocListener<GetAttendanceBloc, GetAttendanceState>(
      listener: listenerGetAttendance,
    ),
  ];

  void onRefresh() {
    fetchProfile();
    fetchAttendance();
  }

  // Each BLoC gets its own fetch + listener pair
  void fetchProfile() { /* ... */ }
  void listenerGetProfile(BuildContext context, GetProfileState state) { /* ... */ }

  void fetchAttendance() { /* ... */ }
  void listenerGetAttendance(BuildContext context, GetAttendanceState state) { /* ... */ }
}
```

---

## Quick Reference: Wiring Checklist

| Step | Location | Action |
|---|---|---|
| 1. Inject BLoC | Cubit constructor | `required this.myBloc` |
| 2. Register provider | `blocProviders()` | `BlocProvider<MyBloc>.value(value: myBloc)` |
| 3. Register listener | `blocListeners()` | `BlocListener<MyBloc, MyState>(listener: listenerMyBloc)` |
| 4. Create fetch method | Cubit §7 | `void fetchX() { myBloc.add(FetchX(body)); }` |
| 5. Create listener method | Cubit §8 | `void listenerMyBloc() { state.when(...) }` |
| 6. Close BLoC | `dispose()` | `myBloc.close()` |
| 7. Read in UI | Section widget | `context.select((Cubit c) => c.state.field)` |
| 8. Loading button | Section widget | `Builder` + `context.watch<Bloc>()` |
| 9. Actions | Section widget | `context.read<Cubit>().onXPressed(context)` |
