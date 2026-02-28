---
description: Always use CLI commands for destructive actions to ensure clean un-registration.
priority: High
---

# Rule 4: Safe Deletion Enforcement

When the user asks you to remove, replace, or delete existing screens, features, or testing suites in the `morpheme-flutter-lite` project, you MUST be exceptionally careful not to break the global compile state of the project.

## Destructive Actions Directives

### 1. Removing Features and Pages
- **NEVER** manually use shell commands like `rm -rf lib/features/auth` or delete files directly from your workspace without extreme caution.
- **NEVER** delete a `Cubit` or `Page` file without also manually tracking down and deleting its registration in the feature's `locator.dart` and global `routes.dart` to prevent compilation failures ("Undefined name", "Missing reference").
- **ALWAYS** default to using the CLI command `morpheme_lite remove feature <feature_name>` when removing an entire feature module.
- **ALWAYS** default to using the CLI command `morpheme_lite remove page <page_name> -f <feature_name>` when deleting a localized presentation page. The CLI automatically purges the references gracefully. 

### 2. Removing Tests
- When a page or feature is deleted, its tests often linger, causing CI/CD pipeline crashes.
- **ALWAYS** invoke `morpheme_lite remove test <feature_name>` or `morpheme_lite remove test <page_name> -f <feature_name>` to automatically clean up the orphan `.dart` and `.feature` tests inside the `test/` directory.

### 3. Refactoring Code (Replacing vs Deleting)
- If you are simply *renaming* a method, class, or widget, ensure you utilize IDE refactoring or global search-and-replace so that importing widgets don't break.
- Running `morpheme_lite analyze` or `flutter analyze` immediately after a deletion is mandatory to verify you haven't left dangling references in the UI.
