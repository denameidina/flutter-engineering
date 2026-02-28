---
name: Frontend Mock Repository
description: Swaps real API with auto-generated mock repository for UI prototyping — controlled by is_dummy flag.
references:
  - .agents/rules/dependency_injection_purity.md
  - .agents/rules/error_handling_and_logging.md
workflows:
  - /morpheme_lite_json2dart
last_verified: 2026-02-23
---

# Skill: Frontend Mock Repository

This skill enables UI development when the backend API isn't ready. The CLI automates the creation of mock repositories returning safe dummy data. 

For the mandatory architectural constraints on why you must **NEVER** manually edit `locator.dart` to achieve this, see **Rule 9 (Dependency Injection Purity)** and **Rule 5 (Error Handling)**.

## Context
Use this skill when:
- The USER says "The API isn't ready", "Mock the response", or "Test the UI without the server."
- Frontend development needs to proceed before backend is complete.

---

## Step 1: Enable Mock Mode

The switch between the real API and the Mock API is controlled entirely by a single flag in `json2dart.yaml`.

1. Define the endpoint with `is_dummy: true`:

```yaml
remote:
  .login: &login
    base_url: *base_url
    path: /login
    method: post
    body: json2dart/json/auth/body/login_body.json
    response: json2dart/json/auth/response/login_response.json
    cache_strategy: just_async
    is_dummy: true    # ← Mock mode enabled
```

2. Generate the logic by triggering the **`/morpheme_lite_json2dart` workflow**.

> **Note**: The CLI completely handles swapping the generated `locator.dart` dependencies for you. Treat the locator as a black box.

---

## Step 2: Understand the Auto-Generated Mock

The mock repository simulates real network behavior with a 1-second delay and safe dummy data:

```dart
// Auto-generated: data/repositories/login_mock_repository_impl.dart
class LoginMockRepositoryImpl implements LoginRepository {
  @override
  Future<Either<MorphemeFailure, LoginEntity>> login(
    LoginBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));  // Simulated delay
    return Right(LoginEntity.dummy());                  // Dummy data
  }
}
```

---

## Step 3: Test Error States (Crucial for UI)

By default, the mock active UI will experience:
- **Loading**: 1-second simulated delay (skeleton/shimmer shows).
- **Success**: Dummy entity data renders in the UI.

To test **Error States** (e.g., Snackbars, validation messages), you must temporarily hack the generated mock repository to throw a `Left(MorphemeFailure)`.

1. Open `data/repositories/your_mock_repository_impl.dart`.
2. Modify the return statement:

```dart
@override
Future<Either<MorphemeFailure, LoginEntity>> login(...) async {
  await Future.delayed(const Duration(seconds: 1));
  
  // ⛔ Comment out Success:
  // return Right(LoginEntity.dummy());
  
  // ✅ Force an Error:
  return Left(MorphemeFailure(
    statusCode: 500,
    title: 'Mock Error',
    message: 'Simulated server error',
  ));
}
```

3. Ensure you revert this change before committing if the mock is meant to stay in the repository for other developers!

---

## Step 4: Activating Real API (Backend Ready)

Once the backend is finished:
1. Set `is_dummy: false` in `json2dart.yaml`.
2. Re-trigger the **`/morpheme_lite_json2dart` workflow**.
3. The UI seamlessly connects to the real server without a single change to the Presentation code.
