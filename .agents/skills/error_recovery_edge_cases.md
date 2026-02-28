---
name: Network Edge Cases & Recovery
description: How to configure morpheme_http inside locator.dart to natively handle JWT injection, Timeouts, and 401 Token Refreshes smoothly.
references:
  - .agents/rules/error_handling_and_either.md
  - .agents/skills/error_boundary.md
last_verified: 2026-02-23
---

# Skill: Network Edge Cases & Recovery

This skill documents how to properly configure the underlying API infrastructure (`morpheme_http`) so that Network Edge cases (401 Expirations, Connection Timeouts) properly yield standard `MorphemeFailure` states into your UI layer.

*Note: As per **Rule 5**, you MUST NEVER build bespoke generic Interceptors or automatic silent-retry systems when using Morpheme. All failures must be user-action oriented.*

## 1. Token Setup & Injection
To attach your Bearer tokens automatically to all outbound requests:

1. Open `lib/core/locator.dart`.
2. Inside `setupLocatorCore()`, uncomment the `authTokenOption` of the `MorphemeHttp` instantiation.

```dart
authTokenOption: AuthTokenOption(
  typeHeader: 'Authorization',
  prefixHeader: 'Bearer', // e.g., 'Bearer 1234abcd'
  
  // 1. Where the system reads the token synchronously
  getToken: () => FlutterSecureStorageHelper.getToken(),
  
  // 2. When to save it after a successful login API call
  authCondition: (request, response) =>
      request.url == MorphemeEndpoints.login,
  onAuthTokenResponse: (response) async {
    final map = jsonDecode(response.body);
    await FlutterSecureStorageHelper.saveToken(map['token']);
    await FlutterSecureStorageHelper.saveRefreshToken(map['refresh_token']);
  },
  
  // 3. When to purge it
  clearCondition: (request, response) =>
      request.url == MorphemeEndpoints.logout,
  onClearToken: () => FlutterSecureStorageHelper.removeToken(),
  
  // 4. White-listed endpoints (no bearer attached)
  excludeEndpointUsageToken: [
    RegExp(r'/login'),
    RegExp(r'/register'),
  ],
),
```

---

## 2. Token Refresh (Graceful 401 Recovery)
When an API returns a 401 Unauthorized, `morpheme_http` can natively intercept the failure, pause all outbound requests, fetch a new token, and replay the original request transparently!

1. Open `lib/core/locator.dart`.
2. Uncomment the `refreshTokenOption` of the `MorphemeHttp` instantiation.

```dart
refreshTokenOption: RefreshTokenOption(
  method: RefreshTokenMethod.post,
  url: MorphemeEndpoints.refreshToken, // Define this in environment.dart
  
  // 1. The Trigger: Intercept 401s (except on the login screen)
  condition: (request, response) =>
      request.url != MorphemeEndpoints.login && response.statusCode == 401,
      
  // 2. Build the Refresh Payload
  getBody: () async {
    final refreshToken = await FlutterSecureStorageHelper.getRefreshToken();
    return { 'refresh_token': refreshToken ?? '' };
  },
  
  // 3. Save the new token (The paused 401 request is then natively replayed!)
  onResponse: (response) async {
    final map = jsonDecode(response.body);
    await FlutterSecureStorageHelper.saveToken(map['token']);
    // Option: also save new refresh token if your backend rotates it
  },
),
```

---

## 3. Timeouts & Re-Connections
Due to the strict User-Action constraint, **Silent Retries are forbidden** in `morpheme-flutter-lite`. 

If the user goes offline or the server takes too long, the API layer immediately throws a `TimeoutFailure` exception.

### Configuring the Maximum Duration
To define how long `morpheme_http` waits before yielding the action-oriented Timeout failure:

```dart
// Inside lib/core/locator.dart => MorphemeHttp
MorphemeHttp(
  timeout: 30000, // Duration in milliseconds (30 Seconds)
  // ...
)
```

### Catching the Timeout in the UI
The timeout will ripple instantly up to your feature's Cubit `listener` implementation. Simply use the standard [Error Boundary Skill](error_boundary.md) to parse it and prompt the user to manually retry:

```dart
// Inside any Cubit _cubit.dart file
void listenerAttendanceToday(
  BuildContext context,
  CheckAttendanceState state,
) {
  state.when(
    onFailed: (state) {
      if (state.failure is TimeoutFailure) {
        // Show an interactive retry Snackbar specifically for timeouts
        context.showSnackBar(
          MoleculeSnackBar.error(
            context: context,
            message: state.failure.errorMessage(context),
            action: SnackBarAction(
              label: context.s.retry,
              textColor: context.color.white,
              onPressed: () => checkAttendanceToday(),
            ),
          ),
        );
      } else {
        // Show Standard API Error
        state.failure.showSnackbar(context);
      }
    },
    // ...
  );
}
```
