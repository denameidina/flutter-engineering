---
description: Ensure predictable State, declarative Cubits, and standardized method ordering.
priority: High
---

# Rule 12: Cubit & State Management

In the `morpheme-flutter-lite` project, the UI layer's state is strictly driven by `MorphemeCubit` and its associated `Equatable` state. When generating or modifying Cubits, you MUST adhere to the following structural and naming conventions.

## 1. The State File (`_state.dart`)
The state must remain a pure data representation of the UI.
- **Equatable**: The state class MUST extend `Equatable` and include all properties in the `props` list.
- **Immutability**: The class MUST contain a `copyWith` method to safely emit new states.
- **Constructors**: The constructor MUST provide initial values for any non-nullable variables.
- **Naming Constraints**: Variables must have clear, best-practice names.
- **No Logic**: Do not place functions or logic inside the State class.

## 2. The Cubit File (`_cubit.dart`)

### A. Non-Reactive Variables
If a variable does NOT require the UI to rebuild when it changes (e.g., `GlobalKey<FormState>`, `TextEditingController`, `ScrollController`, `Timer`), it MUST be defined directly as a variable inside the Cubit class, **NOT** inside the State class. 

### B. Morpheme Lifecycle Methods
`MorphemeCubit` provides hooks that mirror the `StatefulWidget` lifecycle so the UI can remain completely stateless. You can override the following methods inside the Cubit:
- `void initState(BuildContext context)`
- `void initAfterFirstLayout(BuildContext context)`
- `void initArgument<T>(BuildContext context, T widget)`
- `void didUpdateWidget<T>(BuildContext context, T oldWidget, T widget)`
- `void didChangeDependencies(BuildContext context)`
- `void dispose()`

### C. Naming Conventions & Ordering
To maintain readability, the Cubit MUST follow this exact structural order and naming convention:

1. **Constructor**: Define injected Blocs/UseCases here.
2. **Variables**: Define non-reactive variables (Keys, Controllers).
3. **Lifecycle Overrides**: `initState`, `initAfterFirstLayout`, `dispose`, etc.
4. **BLoC Providers/Listeners**: Overrides for `blocProviders` and `blocListeners`.
5. **UI Action Methods**: Methods triggered by the UI. 
    - **Prefix**: `on`
    - **Suffix**: Action name (e.g., `Pressed`, `Changed`, `Submitted`)
    - **Signature**: MUST accept `BuildContext context`.
    - **Example**: `void onLoginPressed(BuildContext context)`
6. **Other Logic**: Any internal formatting or private methods.
7. **API Triggers**: Methods that dispatch events to generated BLoCs.
    - **Prefix**: `fetch`
    - **Example**: `void fetchAttendanceToday()`
8. **API Listeners**: Callbacks provided to `BlocListener` that handle the API response states.
    - **Prefix**: `listener`
    - **Requirement**: MUST use `state.when(...)` to handle `onFailed`, `onSuccess`, and optionally `onInitial`, `onLoading`, `onCanceled`.
    - **Failure Default**: Inside `onFailed`, ALWAYS use `state.failure.showSnackbar(context)`.

## 3. Global State (App-Wide Cubits)
When data must be shared across the entire application (e.g., Theme, Locale, User Auth Profiles), you MUST adhere to the following strict boundaries:

- **Scope Restriction**: A Cubit MUST ONLY be elevated to Global State (injected above `MaterialApp`) if its data is required by more than 3 disparate features. Feature-specific state (like form inputs or pagination cursors) MUST NEVER pollute the global scope; they must remain localized to their respective GoRouter branches.
- **Top-Level Injection**: Global Cubits MUST be registered explicitly inside `lib/app.dart` using a `MultiBlocProvider` surrounding the `MaterialApp.router`.
- **Targeted Rebuilds (The `.select` Mandate)**: When consuming Global State in the UI, developers MUST securely isolate rebuilds by using `context.select<GlobalCubit, Type>` mapped EXACTLY to the required property. Globally watching via `context.watch<GlobalCubit>()` is strictly forbidden, as it forces the entire consuming feature tree to rebuild whenever ANY unrelated global property changes.
- **Dependency Hierarchy**: Feature-scoped Cubits MUST NOT rely on synchronous reads of other Feature-scoped Cubits. If disparate Cubits need to share data, that data MUST be hoisted to a Global Cubit, or passed explicitly as routing parameters.
