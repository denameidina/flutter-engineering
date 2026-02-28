---
name: Global State Management
description: How to define, inject, read, and mutate app-global state (like Profiles, Themes, Locales) across disparate features.
references:
  - .agents/rules/cubit_and_state_management.md
last_verified: 2026-02-23
---

# Skill: Global State Management

This skill covers the setup, injection, and consumption of state that must be shared globally across the entire Flutter application.

For the mandatory rules regarding when to use `BuildContext.select` vs `BuildContext.watch`, ensure you adhere to **Rule 11 (Cubit State Mapping & Injection)**.

## Context
Use this skill when:
- The USER asks to store data that must be accessible *everywhere* (e.g., Auth Tokens, User Profile, App Theme, Active Locale, Unread Notification Counts).
- You are trying to figure out how to pass data easily between 5 different screens without prop-drilling.

---

## 1. Defining the Global Cubit
A global Cubit is typically defined in `lib/core/global_cubit/` or a dedicated feature structure, but heavily decoupled from UI pages.

```dart
class GlobalCubit extends Cubit<GlobalState> {
  GlobalCubit() : super(const GlobalState());

  void changeTheme(ThemeMode theme) {
    emit(state.copyWith(theme: theme));
  }
}
```

## 2. Injecting Global State (`app.dart`)
Inject your global Cubit using `MultiBlocProvider` exactly above the `MaterialApp` inside `lib/app.dart`.

```dart
// lib/app.dart
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Inject at the very top of the tree using MultiBlocProvider
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => GlobalCubit()),
        // Add AuthCubit or ProfileCubit here
      ],
      child: Builder(
        builder: (context) {
          // 2. Read state required for the MaterialApp itself
          final theme = context.select((GlobalCubit bloc) => bloc.state.theme);
          
          return MaterialApp.router(
            title: 'MorphemeLite',
            themeMode: theme,
            routerConfig: locator<GoRouter>(),
          );
        },
      ),
    );
  }
}
```

---

## 3. Reading Global State (Anywhere in UI)
Because the `GlobalCubit` was injected above the router, any page, section, or atom can read its state.

### Using `.select` (Recommended)
Read property-mapped state safely to trigger surgical UI rebuilds as per Rule 12.

```dart
class ProfileAvatarAtom extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 1. Listen ONLY to the user's avatar URL.
    // If the global theme changes, this widget will NOT rebuild.
    final avatarUrl = context.select(
      (ProfileCubit bloc) => bloc.state.user?.avatarUrl,
    );

    if (avatarUrl == null) return const PlaceholderAvatar();
    return Image.network(avatarUrl);
  }
}
```

### Using `.read` (One-time fetch, no re-builds)
If you only need the value once (e.g., inside an `onPressed` callback) and do not want to rebuild when it changes, use `.read`.

```dart
void onSubmitForm(BuildContext context) {
  // Grab the JWT token synchronously.
  final token = context.read<AuthCubit>().state.token;
  submitData(token);
}
```

---

## 4. Mutating Global State
Any child widget can trigger a global rebuild by calling a method on the global Cubit.

```dart
class ThemeToggleSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: const Text('Dark Mode'),
      // Example of reading once to set initial state
      value: context.read<GlobalCubit>().state.theme == ThemeMode.dark,
      onChanged: (isDark) {
        // 1. Mutate the global state. 
        // 2. All widgets using context.select on the theme will rebuild!
        context.read<GlobalCubit>().changeTheme(
          isDark ? ThemeMode.dark : ThemeMode.light,
        );
      },
    );
  }
}
```
