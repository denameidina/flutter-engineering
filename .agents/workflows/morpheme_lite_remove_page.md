---
description: How to Safely Remove a Page using Morpheme CLI Lite
---

# Page Removal Workflow

When a specific screen/page and its distinct components are no longer required within an existing feature, it is highly recommended to use the `morpheme_lite remove page` command rather than manually hunting down the page, states, and routes.

The CLI ensures the targeted page is systematically detached from the feature's architecture and that the Dart applications' dependency tree remains intact.

## Step 1: Execute the Remove Command
To initiate the safe deletion:

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command with the exact name of the page you wish to delete:
```bash
morpheme_lite remove page <page_name> -f <feature_name>
```
*(Replace `<page_name>` with the exact page Name, e.g., `login`)*
*(Replace `<feature_name>` with the associated parent feature, e.g., `auth`)*

## Step 2: Confirmation
**Result**: The CLI processes the deletion surgically through the designated feature:

1. **Component Deletion**: The associated layer files for the page in the `presentation` layer (`pages/<page_name>_page.dart` and `cubit/<page_name>_cubit.dart`) are permanently deleted.
2. **Registration Purge**: The CLI scans the feature's `locator.dart` and the application's global `routes.dart`, automatically eliminating instances of the `Cubit` injection and visual `Route` logic to guarantee successful builds without missing references.

> [!WARNING]
> This command deletes the targeted files permanently from the file system. Ensure you have version control committed to revert changes if the deletion was executed on the wrong page.
