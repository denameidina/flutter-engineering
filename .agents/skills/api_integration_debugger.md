---
name: API Integration Debugger
description: Systematic diagnostic checklist for troubleshooting json2dart integrations, BLoC wiring, state mapping, and UI rendering issues.
references:
  - .agents/rules/dependency_injection_purity.md
  - .agents/rules/page_widget_layouting.md
  - .agents/rules/cubit_and_state_management.md
  - .agents/skills/bloc_to_ui_wiring.md
last_verified: 2026-02-23
---

# Skill: API Integration Debugger

This skill provides a systematic approach to diagnosing and fixing API integration issues — from `json2dart` generation to BLoC wiring, Cubit state, and UI rendering.

## Context
Use this skill when:
- An API call is failing, returning unexpected data, or not triggering at all.
- The UI doesn't update after a successful API response.
- The app crashes during a network request.
- Loading/error states don't show correctly.

## Diagnostic Checklist

### 1. Verify json2dart Configuration

1. Read `json2dart/json2dart.yaml` — check the endpoint:
   - `base_url` matches the intended environment
   - `path` matches the backend URL
   - `method` is correct (`get`, `post`, `put`, `delete`, `multipart`)
   - `body` JSON file path exists and fields match what the API expects
   - `response` JSON file path exists and structure matches the actual API response

2. **Common issue:** Response JSON mismatch — if the API returns `{ "data": { "items": [...] } }` but the response JSON defines `{ "data": [...] }`, the entity will be `null` silently.

3. For multipart uploads, verify `method: multipart` (not `post`) and that the body JSON has a `files` field.

### 2. Verify Locator Registration

1. Read the feature's `locator.dart` — verify the full dependency chain is registered:
   ```
   Cubit → BLoC → UseCase → Repository → DataSource
   ```

2. Check that **every BLoC** injected into the Cubit constructor has its own:
   - `registerFactory(() => MyBloc(useCase: locator()))` — BLoC (factory, NOT singleton)
   - `registerLazySingleton(() => MyUseCase(repository: locator()))` — UseCase

3. Check that the `setupLocator<Feature>()` function is called in `global_variable.dart`.

4. **Common issue:** BLoC registered as `registerLazySingleton` instead of `registerFactory` — causes the BLoC to persist and replay old states across screens.

### 3. Verify Cubit BLoC Wiring (Rule 12)

Check these **four required connections** in the Cubit:

| Check | What to look for |
|---|---|
| Constructor | `required this.myBloc` — BLoC is injected |
| `blocProviders()` | `BlocProvider<MyBloc>.value(value: myBloc)` — makes BLoC available to widget tree |
| `blocListeners()` | `BlocListener<MyBloc, MyState>(listener: listenerMyBloc)` — listens for state changes |
| `dispose()` | `myBloc.close()` — prevents memory leaks |

**If any of these is missing, the API call will appear to "do nothing."**

### 4. Verify Fetch Trigger & Listener

1. Locate the API trigger method (e.g., `fetchProfile()`):
   ```dart
   void fetchProfile() {
     profileBloc.add(FetchProfile(ProfileBody()));
   }
   ```
   - Verify the correct event class is used (`FetchProfile`, not another BLoC's event)
   - Verify the body is constructed correctly

2. Locate the listener method (e.g., `listenerProfileBloc`):
   ```dart
   void listenerProfileBloc(BuildContext context, ProfileState state) {
     state.when(
       onFailed: (state) => state.failure.showSnackbar(context),
       onSuccess: (state) {
         emit(this.state.copyWith(profile: state.data.data));
       },
     );
   }
   ```
   - `state.when()` MUST be used — no `if (state is ...)` pattern
   - `onFailed` MUST call `state.failure.showSnackbar(context)` — no custom try/catch
   - `onSuccess` MUST emit to Cubit state with correct data path (e.g., `state.data.data` not `state.data`)

3. **Common issue:** Wrong data path — `state.data` is the response entity wrapper, actual data is usually at `state.data.data`.

### 5. Verify UI State Reading

Check the Section widgets for correct state reading patterns:

| What | Correct | Wrong |
|---|---|---|
| Cubit data | `context.select((MyCubit c) => c.state.field)` | `context.watch<MyCubit>()` at root |
| Loading | `context.watch<MyBloc>().state.isLoading` | Checking `isLoading` from Cubit state |
| Error | `context.watch<MyBloc>().state.isFailed` | Reading `errorMessage` from Cubit state |
| Actions | `context.read<MyCubit>().onXPressed(context)` | `context.read` cached at top of build |

**Whole section needs loading skeleton:** Use `.watch` directly at section root — no `Builder` needed.

**Only a specific widget needs loading:** Wrap in `Builder` + `.watch` to avoid rebuilding the entire section.

### 6. Common Failure Scenarios

| Symptom | Likely Cause | Fix |
|---|---|---|
| API call does nothing | BLoC missing from `blocProviders()` | Add `BlocProvider.value` |
| Success but UI doesn't update | Wrong data path in `onSuccess` (e.g., `state.data` vs `state.data.data`) | Check response entity structure |
| "Already closed" error | BLoC not in `dispose()` or registered as singleton | Add `.close()` and use `registerFactory` |
| Entire screen rebuilds | `.watch` at section root without `Builder` for specific widget | Move `.watch` into a `Builder` |
| Error not showing | Missing `onFailed` in `state.when()` | Add `state.failure.showSnackbar(context)` |
| Multipart upload fails | `method: post` instead of `method: multipart` | Change to `multipart` in json2dart.yaml |
| Entity fields are null | Response JSON doesn't match actual API response | Compare JSON structure with real API response |
| Locator error at runtime | `setupLocator<Feature>()` not called | Add to `global_variable.dart` |
| Skeleton doesn't appear | Reading loading from Cubit state | Use `context.watch<Bloc>().state.isLoading` |
