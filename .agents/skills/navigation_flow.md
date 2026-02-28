---
name: Navigation Flow
description: Runtime navigation execution patterns inside Cubits — push, go, pop, data passing, and returning results.
references:
  - .agents/rules/routing_enforcement.md
last_verified: 2026-02-23
---

# Skill: Navigation Flow

This skill covers the procedural execution of runtime navigation. It assumes you are writing business logic inside a Cubit UI Action Method.

For the mandatory architectural rules governing these actions (e.g., stack behaviors, auth guards, forbidden practices), you MUST adhere to **Rule 6 (Strict Routing Enforcement)**.
For configuring the routes themselves, see the `route_wiring.md` skill.

## Context
Use this skill when:
- The USER asks "Navigate to X", "Pass data to the detail page", "Return a result from a picker", or "Switch tabs."
- You need the procedural Dart code for triggering `pushNamed`, `goNamed`, `pop`, or `goBranch`.

> **Prerequisite:** The target route must already be wired.

---

## 1. Basic Navigation Methods

All runtime UI interactions MUST be encapsulated in a Cubit method.

### Forward (Add to stack)
```dart
void onSettingsPressed(BuildContext context) {
  context.pushNamed(ConstantRoutes.settings);
}
```

### Replace (Clear stack)
```dart
void onLoginSuccess(BuildContext context) {
  context.goNamed(ConstantRoutes.home);
}
```

### Back (Remove from stack)
```dart
void onBackPressed(BuildContext context) {
  context.pop();
}
```

---

## 2. Passing Data

### Path Parameters (Required)
```dart
void onProductPressed(BuildContext context, String productId) {
  context.pushNamed(
    ConstantRoutes.productDetail,
    pathParameters: {'id': productId},
  );
}
```

### Query Parameters (Optional Filters)
```dart
void onCategorySelected(BuildContext context, String category) {
  context.pushNamed(
    ConstantRoutes.products,
    queryParameters: {'category': category, 'sort': 'newest'},
  );
}
```

### Extra (Complex Objects - Non-Deep-Linked ONLY)
When passing complex objects that cannot be serialized into the URI, pass via `extra` and read via `initArgument` in the receiving Cubit.

**1. Sender Cubit:**
```dart
void onEditPressed(BuildContext context) {
  context.pushNamed(
    ConstantRoutes.editProfile,
    extra: state.profile, // Passes ProfileEntity
  );
}
```

**2. Receiver Cubit (`initArgument`):**
```dart
@override
void initArgument<T>(BuildContext context, T widget) {
  super.initArgument(context, widget);
  if (widget is! EditProfilePage) return;

  if (widget.profile != null) {
    emit(state.copyWith(profile: widget.profile));
  }
}
```

---

## 3. Returning Data (Picker Pattern)

### 1. Calling Cubit (Wait for result)
```dart
void onSelectAddressPressed(BuildContext context) async {
  final result = await context.pushNamed<AddressEntity>(
    ConstantRoutes.addressPicker,
  );

  if (result != null) {
    emit(state.copyWith(selectedAddress: result));
  }
}
```

### 2. Picker Cubit (Return result)
```dart
void onAddressSelected(BuildContext context, AddressEntity address) {
  context.pop(address);
}
```

---

## 4. ShellRoute Tab Switching

To switch bottom navigation tabs, you must call `goBranch` on the `navigationShell` injected into the `MainCubit`.

```dart
void onBottomNavigationBarPressed(int value) {
  // Switches to the branch matching the index
  navigationShell?.goBranch(value);
}

---

## 5. Handling Deep Links & Dynamic Links

When writing logic for a page that will be accessed via Deep Link (e.g., Firebase Dynamic Links, Push Notifications, or Web URLs), the Cubit MUST self-hydrate without relying on `extra`.

```dart
@override
void initArgument<T>(BuildContext context, T widget) {
  super.initArgument(context, widget);
  
  // Example Target Widget
  if (widget is! ProductDetailPage) return;

  // 1. Read the parameter passed from the GoRouter URL (e.g. /product/:id)
  final productId = widget.id;
  
  // 2. Self-hydrate. Never assume the previous screen passed a cached entity 
  // via 'extra'. If 'extra' was null, we MUST fetch from the API.
  if (productId.isNotEmpty) {
     fetchProductDetails(productId); 
  }
}
```
```
