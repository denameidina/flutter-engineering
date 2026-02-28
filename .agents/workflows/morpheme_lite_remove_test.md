---
description: How to Safely Remove Tests using Morpheme CLI Lite
---

# Test Removal Workflow

When a specific page, component, or feature is deleted, its associated unit, widget, or behavioral tests might be left behind causing the CI/CD pipelines to fail. You can use the `morpheme_lite remove test` command to safely and systematically delete targeted test cases from your `test/` directory.

The CLI ensures the targeted test files are completely removed from the test execution path.

## Step 1: Execute the Remove Command
To initiate the safe test deletion:

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command depending on the scope of tests you want to delete:

### Remove Page Tests
If you deleted a page and need its tests removed:
```bash
morpheme_lite remove test <page_name> -f <feature_name>
```
*(Replace `<page_name>` with the exact page Name, e.g., `login`)*
*(Replace `<feature_name>` with the associated parent feature, e.g., `auth`)*

### Remove Feature Tests
If you deleted an entire feature and need all its tests removed:
```bash
morpheme_lite remove test <feature_name>
```

## Step 2: Confirmation
**Result**: The CLI processes the test directory (`test/`) and deletes the related `.dart` test files or `cucumber` definitions.

1. **Test Deletion**: The associated layer files for the page/feature in the `test/` folder (such as `test/.../pages/<page_name>_page_test.dart` or the respective domain/data layer tests) are permanently deleted.
2. **Clean State Check**: This enables your testing environment to run cleanly since it won't crash attempting to test components that no longer exist in the `lib/` directory.

> [!WARNING]
> This command deletes the targeted test files permanently from the file system. Ensure you have version control committed to revert changes if the deletion was executed on the wrong suite.
