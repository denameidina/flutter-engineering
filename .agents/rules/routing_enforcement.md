---
description: Ensure all navigation uses centralized GoRouter configurations.
priority: High
---

# Rule 6: Strict Routing Enforcement (GoRouter)

The `morpheme-flutter-lite` project uses a strict centralized routing system powered by `go_router`. When building navigation or adding new pages, you MUST adhere to the following architecture.

## Core Directives

### 1. Centralized Route Declaration
- **Location**: All route configurations must reside within `lib/routes/`.
- **Feature Separation**: Every feature MUST have its own dedicated route file inside `lib/routes/features/` (e.g., `splash_routes.dart`, `auth_routes.dart`).
- **Master Registration**: These feature route lists MUST be aggregated and spread (`...splashRoutes`, `...authRoutes`) into the master router array inside `lib/routes/routes.dart`.

### 2. Route Definition Rules
- **Constant Names**: **NEVER** hardcode string paths in the UI. Every route MUST be defined as a `static const String` inside `lib/core/constants/constant_routes.dart`.
- **Path Matching**: The `name` and the `path` must be identical, leveraging the `joinRoutes` helper for child routes.
  ```dart
  // Example inside auth_routes.dart
  GoRoute(
    name: ConstantRoutes.login,
    path: joinRoutes([ConstantRoutes.login]), // Ensure path matches name
    builder: (context, state) => const LoginPage(),
  )
  ```

### 3. Navigation Usage & Stack Behavior
- **NEVER** use `Navigator.push()` or standard `MaterialPageRoute`.
- **ALWAYS** use `context.pushNamed(ConstantRoutes.yourRouteName)` or `context.goNamed()`. 
- **Stack Rules**:
  - Use `pushNamed` when you want to add to the stack (e.g., detail pages where the user can press the back button).
  - Use `goNamed` to replace the entire stack (e.g., post-login redirect, onboarding completion where the user cannot go back).
  - Use `pop` to remove the top of the stack.
  - **Exclusivity**: All navigation calls MUST exist exclusively within Cubit UI Action Methods. **NEVER** write navigation logic inline within widget callbacks (e.g., `onTap: () => context.pushNamed(...)` is forbidden).

### 4. Handling Nested Routes (ShellRoutes & Bottom Nav)
- If your application uses a `StatefulShellRoute` (e.g., a Bottom Navigation Bar on the Home screen), child routes natively inherit that shell UI.
- **Tab Switching**: To switch between tabs in a `StatefulShellRoute`, **NEVER** use `context.goNamed()`. You MUST use `navigationShell.goBranch(index)` via the shell's Cubit.
- **Full Screen Overlay**: If you need to push a detail page (e.g., "Product Details") completely **OUTSIDE** of the persistent Bottom Navigation Bar, you MUST explicitly assign the `parentNavigatorKey: rootNavigatorKey` to that route in its definition. This forces the route to render over the entire shell.

### 5. Passing Data Between Screens
- **The Bad Way**: Do NOT pass complex Dart objects utilizing the `extra: myObject` parameter if the screen can be deep-linked. If a user refreshes the web app or opens a deep-link, the `extra` variable is completely wiped and crashes the app. If `extra` MUST be used for complex objects on non-deep-linked screens, the receiving Cubit **MUST** read it strictly via the `initArgument` lifecycle method.
- **The Good Way**: **ALWAYS** prioritize using `pathParameters` (for required ID strings like `/product/123`) or `queryParameters` (for optional filters) in your `GoRoute` definition. This ensures the data is strictly serialized in the URI and survives app restarts.

### 6. Authentication & Route Guards
- **NEVER** handle authentication routing manually inside widget `initState()` methods or via scattered BLoC listeners redirecting users on mount.
- **ALWAYS** rely on the `redirect: (context, state) { ... }` callback globally on the `GoRouter` instance (in `lib/routes/routes.dart`). Security checks MUST read tokens asynchronously using `FlutterSecureStorageHelper.getToken()` directly within the redirect block. This guarantees that unauthenticated users can never accidentally mount a protected route.

### 7. Returning Data After Back Navigation
- When navigating to a new screen that acts as a selector (e.g., choosing an address or picking a contact) where data must be returned to the original screen:
- **Calling Screen**: Use `await context.pushNamed<ReturnType>()` to explicitly declare the type of data you expect back.
- **Closing Screen**: **ALWAYS** use `context.pop(yourData)` to send the object back when closing the screen. Do NOT use secondary state managers or global singletons to pass simple callback data across screens.

### 8. Deep Link & Dynamic Link Protocol
- **State Hydration**: Deep linked screens CANNOT rely on the previous screen's Cubit state. When a user opens a deep link (e.g., `/product/123`), the app launches directly to that route bypassing all intermediate screens. The target route's Cubit MUST be entirely self-sufficient in fetching necessary data using `pathParameters` or `queryParameters`.
- **Banning `extra`**: As stated, never use `extra` for data required to render a deep-linked page. If `extra` is null, the page MUST elegantly fetch the data via API or show an error state, rather than crashing.
- **Redirection**: If a deep link points to a protected route (e.g., `/profile`), the global route guard MUST gracefully redirect to `ConstantRoutes.login`, preserving the intended destination so the user is forwarded there after successful authentication.
