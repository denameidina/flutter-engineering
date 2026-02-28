---
description: Ensure that constants, utilities, and extensions are created uniformly in the correct core directories.
priority: Medium
---

# Rule 10: Standards for Constants, Utilities & Extensions

When building features, the AI may encounter the need to create standalone helpers, universal constants, or Dart object extensions. You MUST organize these inside the `lib/core/` directory using the strict categorizations below to prevent cluttering feature modules.

## 1. Constants (`lib/core/constants/`)
**Rule**: Any hardcoded magic numbers, fixed strings (that are NOT localizations), API endpoints, or regex patterns must be abstracted into classes containing `static const` fields.
- **Location**: Place the file inside `lib/core/constants/`.
- **Naming Pattern**: The file name and class name must clearly describe the constant domain (e.g., `constant_api.dart` / `ConstantApi`, `constant_regex.dart` / `ConstantRegex`, `constant_routes.dart` / `ConstantRoutes`).
- **Forbidden**: Do NOT create global constants scattered randomly in feature directories. Do NOT store text that should be translated here.

## 2. Utilities & Helpers (`lib/core/utils/`)
**Rule**: If a function accomplishes a complex, stateless formatting or processing task (like formatting a Date, validating a complex input, mapping a unique data format), it belongs in a utility file.
- **Location**: Place the file inside `lib/core/utils/`.
- **Class Implementation**: Wrap related functions in a `class` structure or abstract class to prevent global namespace pollution. 
- **Naming Pattern**: Suffix the file and class with `_utils` or `_helper` (e.g., `date_utils.dart` / `DateUtils`, `validator_helper.dart` / `ValidatorHelper`).
- **Dependencies**: Utilities should ideally be pure functions. If they require extensive dependencies (like a database connection or API client), they should likely be an injected **Service** registered in the locator, NOT a static util.

## 3. Extensions (`lib/core/extensions/`)
**Rule**: When you want to add new, concise functionality directly onto an existing Dart or Flutter object (like `String`, `DateTime`, or `BuildContext`), use Dart `extension` syntax.
- **Location**: Place the file inside `lib/core/extensions/`.
- **Naming Pattern**: Suffix the file and extension name with `_extensions` based on the targeted type (e.g., `string_extensions.dart` / `StringExtensions`, `context_extensions.dart` / `ContextExtensions`).
- **Granularity**: Keep extensions hyper-focused. Do not dump unrelated extensions into a single giant `app_extensions.dart` file. Separate them by the core object they extend.
