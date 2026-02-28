---
name: Route Wiring
description: End-to-end walkthrough for adding a new route to a feature, from constant declaration to master registration, following GoRouter best practices.
references:
  - .agents/rules/routing_enforcement.md
  - .agents/workflows/morpheme_lite_page.md
last_verified: 2026-02-23
---

# Skill: Route Wiring

This skill guides you through wiring a new page into the project's centralized GoRouter system. It enforces **Rule 6 (Strict Routing Enforcement)** at every step.

For runtime execution patterns (e.g., how to actually call `pushNamed`, pass data, or read parameters), use the `navigation_flow.md` skill.

## Context
Use this skill when:
- A new page has been created via `morpheme_lite page` and needs to be accessible in the routing tree.
- The USER asks "Add a route for X" or "Make Z accessible from the app."

## Prerequisites
- The target **Feature** and **Page** must already exist under `lib/features/<feature>/<page>/`.

---

## Execution Steps

### 1. Register the Route Constant
Open `lib/core/constants/constant_routes.dart` and add a new `static const String`:

```dart
abstract class ConstantRoutes {
  static const String splash = '/';
  static const String login = 'login';
  // ↓ Add your new route here
  static const String settings = 'settings';
}
```

**Rule:** Only the root route (`splash`) uses `/`. All others are **relative segments** (no leading slash).

### 2. Create or Update the Feature Route File
Each feature MUST have its own route file at `lib/routes/features/<feature>_routes.dart`.

**If the file doesn't exist**, create it:

```dart
import 'package:go_router/go_router.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_routes.dart';
import 'package:morpheme_flutter_lite/features/<feature>/<page>/presentation/pages/<page>_page.dart';
import 'package:morpheme_flutter_lite/routes/helper/helper_routes.dart';

List<RouteBase> <feature>Routes = [
  GoRoute(
    name: ConstantRoutes.<routeName>,
    path: joinRoutes([ConstantRoutes.<routeName>]),
    builder: (context, state) => const <PageName>Page(),
  ),
];
```

**If the file already exists**, append a new `GoRoute` entry inside the existing list.

**Rules:**
- `name` and `path` MUST both use the same `ConstantRoutes.<routeName>`.
- `path` MUST be wrapped with `joinRoutes([...])`.

### 3. Register in the Master Router
Open `lib/routes/routes.dart` and spread the feature array into the root `routes` list:

```dart
import 'package:morpheme_flutter_lite/routes/features/<feature>_routes.dart';

abstract class Routes {
  static GoRouter router = GoRouter(
    // Global redirects (Auth guards) are managed here per Rule 6
    redirect: (context, state) async { ... },
    routes: [
      ...splashRoutes,
      ...authRoutes,
      ...<feature>Routes,  // ← Add your feature route array here
    ],
  );
}
```

---

## Route Architecture Variations

### Defining Path Parameters (Dynamic Variables)
If the route requires dynamic path parameters (e.g., `/product/123`), declare them in the constant and read them in the builder:

```dart
// constant_routes.dart
static const String productDetail = 'product/:id';

// feature_routes.dart
GoRoute(
  name: ConstantRoutes.productDetail,
  path: joinRoutes([ConstantRoutes.productDetail]),
  builder: (context, state) => ProductDetailPage(
    // Extract the parameter and pass it to the Page widget
    id: state.pathParameters['id']!,
  ),
),
```

### Rendering Full-Screen (Outside Bottom Nav)
If the app uses a `ShellRoute` for bottom navigation, force a child route to render completely over it by utilizing the `parentNavigatorKey`:

```dart
GoRoute(
  parentNavigatorKey: rootNavigatorKey,  // ← Renders OUTSIDE the shell
  name: ConstantRoutes.productDetail,
  path: joinRoutes([ConstantRoutes.productDetail]),
  builder: (context, state) => const ProductDetailPage(),
),
```
