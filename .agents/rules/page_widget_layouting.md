---
description: Ensure clean layout architectures by clearly separating Scaffold Pages from their composite Widgets.
priority: High
---

# Rule 11: Page and Widget Layouting

To maintain readability and prevent "Spaghetti UI" in the `morpheme-flutter-lite` project, you MUST adhere to strict separation of concerns when building out the UI inside `lib/features/{feature}/presentation/`.

## Core Directives

### 1. The Page is the Orchestrator (`pages/`)
- A file generated inside the `pages/` directory (e.g., `login_page.dart`) acts as the root layout orchestrator for that specific screen.
- **Rule (Scaffold Only)**: The `build()` method of a Page MUST generally only return a `Scaffold` (or `SafeArea`). 
- **Rule (Skeleton)**: Do NOT write massive 500-line widget trees directly inside the Page's `Scaffold.body`. The `body` should be a layout container (like a `Column` or `SingleChildScrollView`) that simply lists out the child Sections.
  ```dart
  // Correct Orchestration Example
  body: SingleChildScrollView(
    padding: EdgeInsets.all(ConstantSizes.defaultPadding),
    child: Column(
      children: [
        HeaderSection(),
        AtomSpacing.vertical16(),
        FormSection(),
      ],
    ),
  )
  ```
- **Rule (Spacing)**: Control the spacing and padding between different Sections at the Page level (using `AtomSpacing` or `Padding`), so the Sections themselves can remain entirely flush and reusable.

### 2. Sections are the Composites (`widgets/`)
- **Rule (Section Naming)**: Any distinct part of a Page (e.g., a "Product Header", a "List of Reviews", a "Registration Form") MUST be extracted into its own separate file inside the `widgets/` directory. **These files MUST ALWAYS be suffixed with `_section.dart`** (e.g. `form_section.dart`, `header_section.dart`).
- **Rule (Component Preference)**: Before creating a new UI element from scratch, ALWAYS check `lib/core/components/` to see if a reusable Atomic widget exists. If a custom Section you are building becomes reusable across different features, you MUST promote it to the `lib/core/components/` directory as an Atomic Design composite.

### 3. State Management Performance (.select vs .watch)
To keep rendering highly performant and prevent full-screen repaints, STRICTLY follow these context hook rules:
- **`context.read<MyCubit>()`**: Use ONLY for executing actions (e.g., `onPressed: () => context.read<LoginCubit>().onLoginPressed()`).
- **`context.select()` Formatting**: STRONGLY prefer `.select` over `.watch` when you only need to rebuild a widget based on a single localized field changing. When using it, follow the strict naming format: `context.select((MyCubit cubit) => cubit.state.variableName)` (or `bloc` if it is a BLoC/Cubit reading a direct property like `bloc.emailKey`).
- **`context.watch<MyBloc>()`**: **Warning!** Do NOT use this at the root `build()` of a Section unless absolutely necessary, or the entire Section will rebuild on every state emission. Instead, wrap the specific widget that needs reactive data (like a loading button) inside a `Builder` and call `.watch` inside that local scope.
  ```dart
  Builder(builder: (context) {
    // Only this builder rebuilds when state changes!
    final state = context.watch<LoginBloc>().state; 
    return AtomButton(isLoading: state.isLoading);
  })
  ```

### 4. Layout & Form Best Practices
- **Spacing / Constants First**: Do NOT hardcode arbitrary double values for sizes or padding (e.g., `padding: EdgeInsets.all(16)`). ALWAYS invoke constants from `ConstantSizes` (e.g., `ConstantSizes.defaultPadding`).
- **Form Global Keys**: For complex input validation, STRONGLY prefer using `GlobalKey<MoleculeTextFieldState>` initialized in the Cubit instead of generic `TextEditingController` objects. This allows you to encapsulate full validation logic directly in the Cubit (e.g., `if (emailKey.validate())`).
- **Validation**: Ensure both Positive and Negative validation cases are handled via `ValidatorUtil` (e.g., "Field cannot be empty" vs "Format is invalid").
