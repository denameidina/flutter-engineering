---
name: Build Complex Form
description: Build forms with GlobalKey-based MoleculeTextField, ValidatorUtil, and optimized submit button — following Rules 10, 11, 12, and project patterns.
references:
  - .agents/rules/standardized_utilities.md
  - .agents/rules/page_widget_layouting.md
  - .agents/rules/cubit_and_state_management.md
last_verified: 2026-02-23
---

# Skill: Build Complex Form

This skill guides you through building data-entry forms (login, registration, settings) using `GlobalKey<MoleculeTextFieldState>`, `MoleculeTextField`, `ValidatorUtil`, and optimized reactivity — per **Rule 11 (Page & Widget Layouting)** and **Rule 12 (Cubit & State Management)**.

## Context
Use this skill when:
- The USER asks "Build a form", "Add inputs", or "Create a login/registration screen."
- Any screen where the user must type and submit data.

---

## Step 1: Define GlobalKeys in the Cubit (Rule 12)

Each input field gets a `GlobalKey<MoleculeTextFieldState>` — this gives access to `.text` (value) and `.validate()` (validation):

```dart
class LoginCubit extends MorphemeCubit<LoginStateCubit> {
  LoginCubit({required this.loginBloc}) : super(LoginStateCubit());

  final LoginBloc loginBloc;

  // 2. Non-reactive variables — GlobalKeys for each field
  final emailKey = GlobalKey<MoleculeTextFieldState>();
  final passwordKey = GlobalKey<MoleculeTextFieldState>();

  // 5. UI Action Methods
  void onLoginPressed(BuildContext context) {
    if (emailKey.validate() && passwordKey.validate()) {
      fetchLogin();
    }
  }

  // 7. API Triggers
  void fetchLogin() {
    loginBloc.add(
      FetchLogin(LoginBody(
        email: emailKey.text,      // Read value from key
        password: passwordKey.text,
      )),
    );
  }
}
```

### Key API for GlobalKey<MoleculeTextFieldState>

| Method | Purpose |
|---|---|
| `emailKey.text` | Get current text value |
| `emailKey.validate()` | Run validator, show error if invalid, return `true`/`false` |
| `emailKey.currentState?.clear()` | Clear the field |

---

## Step 2: Create Validators (Rule 10)

Validators live in `lib/core/utils/validator_util.dart`. Each returns `ValidatorValue?` — `null` means valid:

```dart
abstract class ValidatorUtil {
  static ValidatorValue? emailValidator(BuildContext context, String value) {
    if (value.isEmpty) {
      return ValidatorValue.error('Email is required');
    } else if (!value.isEmail) {
      return ValidatorValue.error('Email is invalid');
    }
    return null;  // Valid
  }

  static ValidatorValue? passwordValidator(BuildContext context, String value) {
    if (value.isEmpty) {
      return ValidatorValue.error('Password is required');
    } else if (value.length < 6) {
      return ValidatorValue.error('Password must be at least 6 characters');
    }
    return null;  // Valid
  }
}
```

**To add a new validator**, create a new static method in `ValidatorUtil` following the same pattern:

```dart
static ValidatorValue? phoneValidator(BuildContext context, String value) {
  if (value.isEmpty) {
    return ValidatorValue.error('Phone number is required');
  } else if (!RegExp(r'^[0-9]{10,13}$').hasMatch(value)) {
    return ValidatorValue.error('Phone number is invalid');
  }
  return null;
}
```

---

## Step 3: Build the Form Section (Rule 11)

Create a separate `form_section.dart` in `widgets/`. Read keys via `context.select`, use `MoleculeTextField` for inputs, and wrap the submit button in `Builder`:

```dart
// widgets/form_section.dart
class FormSection extends StatelessWidget {
  const FormSection({super.key});

  @override
  Widget build(BuildContext context) {
    final emailKey = context.select((LoginCubit cubit) => cubit.emailKey);
    final passwordKey = context.select((LoginCubit cubit) => cubit.passwordKey);

    return Column(
      children: [
        MoleculeTextField(
          key: emailKey,
          title: 'Email',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(hintText: 'Enter your email'),
          validator: ValidatorUtil.emailValidator,
        ),
        AtomSpacing.vertical16(),
        MoleculeTextField(
          key: passwordKey,
          title: 'Password',
          isPassword: true,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(hintText: '••••••••••••'),
          validator: ValidatorUtil.passwordValidator,
        ),
        AtomSpacing.vertical16(),
        // Submit button — only this rebuilds on BLoC state change
        Builder(
          builder: (context) {
            final isLoading = context.watch<LoginBloc>().state.isLoading;
            return AtomButton.elevated(
              text: 'Login',
              isLoading: isLoading,
              onPressed: () =>
                  context.read<LoginCubit>().onLoginPressed(context),
            );
          },
        ),
      ],
    );
  }
}
```

### MoleculeTextField Properties

| Property | Purpose | Example |
|---|---|---|
| `key` | GlobalKey for validation & text access | `emailKey` |
| `title` | Label above the field | `'Email'` |
| `isPassword` | Toggle password visibility | `true` |
| `keyboardType` | Keyboard type | `TextInputType.emailAddress` |
| `textInputAction` | Key action (next/done) | `TextInputAction.next` |
| `decoration` | Hint text | `InputDecoration(hintText: '...')` |
| `validator` | Validator function | `ValidatorUtil.emailValidator` |

---

## Common Form Patterns

### Multi-Field Validation (All Fields at Once)

```dart
void onSubmitPressed(BuildContext context) {
  final isValid = [
    nameKey.validate(),
    emailKey.validate(),
    phoneKey.validate(),
    passwordKey.validate(),
  ].every((v) => v);  // Validates ALL fields, shows all errors at once

  if (isValid) fetchRegister();
}
```

### Dropdown / Picker Fields

For non-text fields (dropdown, date picker), store the value in Cubit state instead of GlobalKey:

```dart
// State
final String? selectedCity;

// Cubit
void onCitySelected(String city) {
  emit(state.copyWith(selectedCity: city));
}

// UI — read via context.select
final selectedCity = context.select(
  (RegisterCubit cubit) => cubit.state.selectedCity,
);
```

### Pre-filling Form Fields

When editing existing data, set the initial value in `initArgument`:

```dart
@override
void initArgument<T>(BuildContext context, T widget) {
  super.initArgument(context, widget);
  if (widget is! EditProfilePage) return;

  final profile = widget.profile;
  if (profile != null) {
    emailKey.currentState?.setText(profile.email);
    nameKey.currentState?.setText(profile.name);
  }
}
```
