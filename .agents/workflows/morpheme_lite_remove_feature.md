---
description: How to Safely Remove a Feature using Morpheme CLI Lite
---

# Feature Removal Workflow

When an entire feature and all its grouped pages/components are no longer needed, it's safer to use the `morpheme_lite remove feature` command rather than manually deleting folders. 

The CLI provides automated, safe cleanup by deleting the targeted feature directory and recursively un-registering all associated dependencies, locators, and routes to avoid compile-time errors.

## Step 1: Execute the Remove Command
To initiate the safe deletion:

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command with the exact name of the feature you wish to remove:
```bash
morpheme_lite remove feature <feature_name>
```
*(Replace `<feature_name>` with the name of the feature, e.g., `auth`, `profile`)*

## Step 2: Confirmation
**Result**: The CLI executes a comprehensive clean-up process across your clean architecture implementation.
1. **Directory Deletion:** The entire `lib/features/<feature_name>/` folder (including its presentation, domain, and data layers) is permanently completely deleted.
2. **Dependency Un-registration:** The CLI scans the global dependency injector and router to automatically remove traces of the feature's `locator.dart` and `routes.dart`, ensuring your codebase compiles successfully without "Missing reference" errors.

> [!WARNING]
> This command is irreversible and permanently deletes the local files associated with the feature immediately. Ensure you have committed any changes or confirmed the deletion scope beforehand!
