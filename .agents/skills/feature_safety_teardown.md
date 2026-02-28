---
name: Feature Safety Teardown
description: Safely removes all traces of a feature from the project — manual verification of locators, routes, and orphan cross-references.
references:
  - .agents/rules/safe_deletion.md
workflows:
  - /morpheme_lite_remove_feature
  - /morpheme_lite_remove_page
  - /morpheme_lite_remove_test
last_verified: 2026-02-23
---

# Skill: Feature Safety Teardown

This skill acts as a Master Checklist ensuring that removing a feature does not result in broken builds, orphaned locators, or dead routes. 

Execute these steps systematically when asked to "delete," "remove," or "teardown" a feature to comply with **Rule 4: Safe Deletion Enforcement**.

## Context
Use this skill when:
- The USER asks "Remove the checkout feature", "Delete the profile module", or "Teardown this feature."

> ⚠️ **This is irreversible.** Ensure the USER has committed changes before proceeding.

---

## Step 1: Run CLI Teardown Workflows

You **MUST** use the official CLI workflows to remove the files from disk. The CLI safely deletes the directories and handles most of the internal un-registrations.

Run the appropriate workflow based on what needs deleting:
- **`/morpheme_lite_remove_feature`** (For entire modules)
- **`/morpheme_lite_remove_page`** (For individual UI pages)
- **`/morpheme_lite_remove_test`** (For cleaning up orphaned tests)

---

## Step 2: Manual Verification

The CLI handles most cleanup, but its AST parser notoriously misses certain global `locator` and `route` registrations. Always verify these files manually to prevent "Undefined name" compile crashes:

### Locator Check — `lib/core/global_variable.dart`
```dart
// ❌ Delete if still present
import 'package:morpheme_flutter_lite/features/chat/chat/locator.dart';
setupLocatorChat();  // Remove this line
```

### Route Check — `lib/routes/routes.dart`
```dart
// ❌ Delete if still present
import 'package:morpheme_flutter_lite/routes/features/chat_routes.dart';
routes: [
  ...chatRoutes,  // Remove this spread
],
```

### Route Constants — `lib/core/constants/constant_routes.dart`
```dart
// ❌ Delete constants only used by the removed feature
static const String chat = 'chat';
static const String chatDetail = 'chat/:id';
```

---

## Step 3: Check for Cross-Feature References

Search for any remaining references to the deleted feature across the entire codebase. A deleted feature often leaves broken imports in *other* features.

| What to search | Where |
|---|---|
| Feature imports | `import '...features/<feature>...'` |
| Entity references | Other Cubits referencing deleted entities |
| Route navigation | `context.pushNamed(ConstantRoutes.<deleted>)` in other features |
| Shared BLoCs | Other features using BLoCs from the deleted feature |
| ARB keys | Localization keys exclusively used by the deleted feature |

### Common Cross-References

```dart
// ❌ Other feature navigating to deleted route
void onChatPressed(BuildContext context) {
  context.pushNamed(ConstantRoutes.chat);  // Broken reference
}

// ❌ Other feature importing deleted entity
import 'package:morpheme_flutter_lite/features/chat/domain/entities/chat_entity.dart';
```

---

## Step 4: Clean Up Localization (If Applicable)

If the feature had its own ARB keys:
- **Flat structure:** Remove orphaned keys from `en.arb` and `id.arb`
- **Directory structure:** Delete `assets/l10n/en/<feature>.arb` and `assets/l10n/id/<feature>.arb`
- Run `morpheme_lite l10n` to regenerate `context.s` getters.

---

## Step 5: Verify Build

Run compilation analysis to catch any remaining dead references missed during the manual sweep:

```bash
flutter analyze
```

If clean, the teardown is complete.

---

## Teardown Checklist

| Step | Check | Status |
|---|---|---|
| 1 | Workflow executed | ☐ |
| 2a | Locator manually removed from `global_variable.dart` | ☐ |
| 2b | Routes manually removed from `routes.dart` | ☐ |
| 2c | Constants manually removed from `constant_routes.dart` | ☐ |
| 3 | No cross-feature imports remain | ☐ |
| 3 | No navigation to deleted routes | ☐ |
| 4 | Orphaned ARB keys manually removed | ☐ |
| 5 | `flutter analyze` passes | ☐ |
