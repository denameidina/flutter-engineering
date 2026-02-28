---
name: Bottom Sheet Dialog
description: Shows bottom sheets and dialogs using the project's context extensions (showMyBottomSheet, showMyDialog) with AlertDialogType, ConfirmDialogType, and WidgetDialogType.
references:
  - .agents/rules/cubit_and_state_management.md
  - .agents/rules/atomic_design_and_assets.md
last_verified: 2026-02-23
---

# Skill: Bottom Sheet & Dialog

This skill guides you through showing bottom sheets and dialogs using the project's `BuildContext` extensions in `core/extensions/build_context_extension.dart`, following **Rule 12 (Cubit & State Management)** and **Rule 3 (Atomic Design)**.

## Context
Use this skill when:
- The USER asks "Show a confirmation dialog", "Open a bottom sheet", or "Add a picker sheet."
- You need to display modal UI for confirmations, alerts, forms, or selections.

## Key Components

| Component | Location | Purpose |
|---|---|---|
| `context.showMyDialog()` | `core/extensions/build_context_extension.dart` | Styled dialog with title, content, and action buttons |
| `context.showMyBottomSheet()` | `core/extensions/build_context_extension.dart` | Modal bottom sheet with optional title and close button |
| `AlertDialogType` | `core/extensions/build_context_extension.dart` | Single positive button (e.g., "OK") |
| `ConfirmDialogType` | `core/extensions/build_context_extension.dart` | Positive + negative buttons (e.g., "Agree" / "Cancel") |
| `WidgetDialogType` | `core/extensions/build_context_extension.dart` | Fully custom widget as the action area |

---

## Dialogs

### 1. Alert Dialog (Single Action)

Use `AlertDialogType` for informational dialogs with a single "OK" button:

```dart
void onInfoPressed(BuildContext context) {
  context.showMyDialog(
    title: context.s.information,
    content: [
      TextSpan(text: context.s.yourSessionExpired),
    ],
    type: AlertDialogType(
      positiveText: context.s.oke, // Optional, defaults to context.s.oke
      onPositivePressed: () {
        // Action after dismissal
        context.goNamed(ConstantRoutes.login);
      },
    ),
  );
}
```

### 2. Confirmation Dialog (Two Actions)

Use `ConfirmDialogType` for decisions requiring positive/negative action:

```dart
void onDeletePressed(BuildContext context) {
  context.showMyDialog(
    title: context.s.deleteConfirmation,
    content: [
      TextSpan(text: context.s.areYouSureDeleteThis),
      TextSpan(
        text: state.itemName,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      TextSpan(text: '?'),
    ],
    type: ConfirmDialogType(
      positiveText: context.s.agree,   // Optional, defaults to context.s.agree
      negativeText: context.s.cancel,  // Optional, defaults to context.s.cancel
      onPositivePressed: () {
        // User confirmed
        fetchDeleteItem();
      },
      onNegativePressed: () {
        // User cancelled — dialog auto-closes
      },
    ),
  );
}
```

### 3. Custom Widget Dialog

Use `WidgetDialogType` for fully custom action areas:

```dart
void onCustomActionPressed(BuildContext context) {
  context.showMyDialog(
    title: context.s.selectOption,
    content: [
      TextSpan(text: context.s.chooseOneOfTheFollowing),
    ],
    type: WidgetDialogType(
      child: Column(
        children: [
          AtomButton.elevated(
            text: context.s.option1,
            onPressed: () {
              Navigator.pop(context);
              // Handle option 1
            },
          ),
          AtomSpacing.vertical8(),
          AtomButton.outlined(
            text: context.s.option2,
            onPressed: () {
              Navigator.pop(context);
              // Handle option 2
            },
          ),
        ],
      ),
    ),
  );
}
```

### 4. Dialog with Return Value

`showMyDialog<T>` supports returning a value:

```dart
void onSelectPressed(BuildContext context) async {
  final result = await context.showMyDialog<bool>(
    title: context.s.confirm,
    content: [TextSpan(text: context.s.proceedWithAction)],
    type: ConfirmDialogType(
      onPositivePressed: () {
        // Dialog returns true via Navigator.pop result
      },
    ),
  );

  if (result == true) {
    // User confirmed
  }
}
```

---

## Bottom Sheets

### 5. Simple Bottom Sheet

Use `context.showMyBottomSheet()` for modal content with an optional title and built-in close button:

```dart
void onFilterPressed(BuildContext context) {
  context.showMyBottomSheet(
    title: context.s.filter,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Filter options content
        ListTile(
          title: Text(context.s.newest),
          onTap: () {
            Navigator.pop(context);
            // Apply filter
          },
        ),
        ListTile(
          title: Text(context.s.oldest),
          onTap: () {
            Navigator.pop(context);
            // Apply filter
          },
        ),
      ],
    ),
  );
}
```

### 6. Bottom Sheet Without Title

Omit the `title` parameter — the close button still appears:

```dart
void onSharePressed(BuildContext context) {
  context.showMyBottomSheet(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ShareOption(icon: Icons.link, label: context.s.copyLink),
        ShareOption(icon: Icons.share, label: context.s.shareVia),
      ],
    ),
  );
}
```

### 7. Bottom Sheet with Return Value

`showMyBottomSheet<T>` supports returning a value:

```dart
void onSelectCategoryPressed(BuildContext context) async {
  final selected = await context.showMyBottomSheet<String>(
    title: context.s.selectCategory,
    child: ListView.builder(
      shrinkWrap: true,
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(categories[index]),
          onTap: () => Navigator.pop(context, categories[index]),
        );
      },
    ),
  );

  if (selected != null) {
    emit(state.copyWith(selectedCategory: selected));
  }
}
```

---

## Built-in Behavior

| Feature | Dialog (`showMyDialog`) | Bottom Sheet (`showMyBottomSheet`) |
|---|---|---|
| Close button | ✅ X icon in header | ✅ X icon in header |
| Auto-dismiss | Via `Navigator.pop(context)` in `DialogType` | Manual `Navigator.pop(context)` |
| Rounded corners | `ConstantSizes.s16` | `ConstantSizes.s24` (top only) |
| `useRootNavigator` | Default Flutter behavior | `true` (overlays over nested navigators) |
| Return value | `showMyDialog<T>` | `showMyBottomSheet<T>` |

## Dialog vs Bottom Sheet — When to Use

| Use Case | Recommended |
|---|---|
| Confirmation (delete, logout) | `showMyDialog` + `ConfirmDialogType` |
| Informational alert | `showMyDialog` + `AlertDialogType` |
| Picker / selection list | `showMyBottomSheet` |
| Form input (short) | `showMyBottomSheet` |
| Full-screen form | Separate page (not a sheet/dialog) |
