---
description: How to Create a New Page using Morpheme CLI Lite
---

# Page Creation Workflow

Follow these steps to generate a new page within a feature in your Morpheme Flutter Lite project. The primary focus of generating a page is to create the Clean Architecture skeleton so developers can immediately focus on the Presentation Layer (UI layout and business logic).

## Step 1: Generate the Page Skeleton
Run the page command to construct the directory skeleton and basic setup inside a pre-existing feature.

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command:
```bash
morpheme_lite page <page_name> -f <feature_name>
```
*(Replace `<page_name>` with the name of your page, e.g., `login`)*
*(Replace `<feature_name>` with the name of the feature it belongs to, e.g., `auth`)*

**Result**: The CLI constructs the base skeleton inside `lib/features/<feature_name>/` and registers the page to the pre-existing `locator.dart`.

## Step 2: Focus on Presentation Layer (Slicing & Business Logic)

Once the skeleton is complete, **the AI and developers should focus exclusively on the Presentation Layer**. The CLI has already generated templates for you.

You will find the generated presentation components in:
`lib/features/<feature_name>/presentation/`

1. **Pages (`pages/<page_name>_page.dart`)**: This is the main UI entry point. Start building out the page structure or "slicing" the UI design here.
2. **Cubit (`cubit/<page_name>_cubit.dart` & `state`)**: The business logic and state management are ready. Implement the required functions linking UI actions to state changes.
3. **Widgets (`widgets/`)**: Build layout sections for this specific page here (e.g., header section, form section, list section). Atomic components should be kept in the shared directory.

*(No need to build the Domain/Data layers manually for APIs at this stage.)*

## Step 3: Generate Domain & Data Layers (When API is Ready)

The Domain and Data layers associated with this page should only be touched when integrating backend data.

When you are ready to connect to an API:
1. Ensure your JSON schema is defined.
2. Run the JSON to Dart generator:
```bash
morpheme_lite json2dart -f <feature_name> -p <page_name>
```

**Result**: The CLI will automatically generate the Data Layer (Models, Data Sources, Repositories implementations) and the Domain Layer (Entities, Use Cases, Repository interfaces) required for your page to function with real data.
