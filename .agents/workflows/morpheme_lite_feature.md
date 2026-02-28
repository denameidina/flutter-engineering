---
description: How to Create a New Feature using Morpheme CLI Lite
---

# Feature Creation Workflow

Follow these steps to generate a new feature module in your Morpheme Flutter Lite project. 

## Step 1: Initialize the Feature
Run the feature command to create the directory structure and the `locator.dart` file.

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command:
```bash
morpheme_lite feature <feature_name>
```
*(Replace `<feature_name>` with the name of your feature, for example: `auth`, `profile`, `product`)*

**Result**: This creates the directory `lib/features/<feature_name>/` and generates the `locator.dart` file inside it. The locator file is essential for injecting dependencies later.

## Step 2: Generate UI Pages (Optional but Common)
To actually build the visible screens and the bloc templates (domain and presentation layers), you now need to generate a page.

1. Run the page command:
```bash
morpheme_lite page <page_name>
```
2. When prompted by the CLI, select the `<feature_name>` you created in Step 1.

**Result**: The CLI will generate the corresponding presentation files, domain logic, and automatically update the `locator.dart` file in your feature directory to register these new components.

## Step 3: Generate API Models from JSON (If API needed)
If your feature needs to talk to a backend, you'll likely need to generate dart models from JSON schemas. You can use the `json2dart` command.

1. Create models for a specific feature and page:
```bash
morpheme_lite json2dart -f <feature_name> -p <page_name>
```

2. Create models for an entire feature:
```bash
morpheme_lite json2dart -f <feature_name>
```

3. Create models globally for all features:
```bash
morpheme_lite json2dart
```
*(Following generation, update the endpoints and repositories within your feature to map the newly generated models to your data source)*

## Summary
The recommended flow is always:
`morpheme_lite feature` ➡️ `morpheme_lite page` ➡️ `morpheme_lite json2dart` ➡️ Connect API/Data implementations.
