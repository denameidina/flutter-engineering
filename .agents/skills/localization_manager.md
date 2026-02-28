---
name: Localization Cookbook
description: Guides the extraction of hardcoded UI strings into ARB JSON files, featuring ICU parameterized syntax and context.s widget integration.
references:
  - .agents/rules/localization_enforcement.md
  - .agents/rules/atomic_design_and_assets.md
workflows:
  - /morpheme_lite_l10n
last_verified: 2026-02-23
---

# Skill: Localization Cookbook

This skill focuses strictly on mapping hardcoded UI strings into the raw `assets/l10n/` ARB (JSON) files and injecting the generated `context.s` properties back into the Dart widget tree.

For the CLI instructions on how to actually compile the ARB files into the `context.s` generation, run the **`/morpheme_lite_l10n` workflow**. 

For the mandatory architectural constraints detailing the file structures and key naming conventions, see **Rule 8 (Localization Enforcement)**.

## Context
Use this skill when:
- The USER asks "Localize this feature", "Extract strings", or "Add translations."
- A code audit reveals hardcoded text in the Presentation layer.

---

## Step 1: Identify Hardcoded Strings

Scan the local `pages/` and `widgets/` for hardcoded text in:

| Location | Example |
|---|---|
| `Text('...')` | `Text('Login')` |
| `hintText:` | `hintText: 'Enter your email'` |
| `title:` | `AppBar(title: Text('Settings'))` |
| `label:` | `BottomNavigationBarItem(label: 'Home')` |
| Snackbar messages | `message: 'Success'` |
| Validator errors | `ValidatorValue.error('Email is required')` |

Generate semantic camelCase keys for each:
- `'Login'` → `login`
- `'Enter your email'` → `enterYourEmail`
- `'Check in successful'` → `checkInSuccess`

---

## Step 2: Add Keys to ARB Files

ARB files reside in `assets/l10n/` and are strictly JSON-formatted.

### ARB Format Example

```json
{
  "@@locale": "en",
  "login": "Login",
  "enterYourEmail": "Enter your email",
  "checkInSuccess": "Check in successful",
  "welcomeUser": "Welcome, {name}!",
  "itemCount": "{count} items"
}
```

```json
{
  "@@locale": "id",
  "login": "Masuk",
  "enterYourEmail": "Masukkan email Anda",
  "checkInSuccess": "Check in berhasil",
  "welcomeUser": "Selamat datang, {name}!",
  "itemCount": "{count} item"
}
```

### Parameterized Strings (ICU Syntax)

If a dynamic string contains variables, use the `{param}` syntax in the JSON:

```json
"welcomeUser": "Welcome, {name}!"
"orderStatus": "Order #{orderId} is {status}"
```

This ensures the generated Dart code accepts strongly-typed arguments:
```dart
Text(context.s.welcomeUser(name: user.name))
Text(context.s.orderStatus(orderId: order.id, status: order.status))
```

---

## Step 3: Replace in UI

Once you run the `/morpheme_lite_l10n` workflow to generate `s.dart`, you can consume the properties directly. 

No manual imports are needed in the UI files — `context.s` automatically resolves through the `BuildContext`.

```dart
// ❌ Before — hardcoded
Text('Login')
hintText: 'Enter your email'
message: 'Check in berhasil'

// ✅ After — localized
Text(context.s.login)
hintText: context.s.enterYourEmail
message: context.s.checkInSuccess
```

### Common Usage Patterns

```dart
// AppBar
AppBar(title: Text(context.s.settings))

// Snackbar
MorphemeSnackBar.success(context: context, message: context.s.checkInSuccess)

// Validator (pass context)
ValidatorValue.error(context.s.emailRequired)

// Bottom Navigation
BottomNavigationBarItem(label: context.s.home)
```

---

## Extraction Checklist

| Check | Action |
|---|---|
| `Text('...')` with literal string | Extract to ARB, use `context.s.key` |
| `hintText`, `label`, `title` with literal | Extract to ARB |
| Snackbar/dialog message | Extract to ARB |
| Validator error string | Extract, pass `context` to validator |
| Key defined in one locale only | Expand to ALL locale files |
| Dynamic text with variables | Map using ICU `{param}` syntax |
| Finished mapping keys | Trigger the `/morpheme_lite_l10n` workflow |
