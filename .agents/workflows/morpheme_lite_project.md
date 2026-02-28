---
description: How to Manage Your Project using Morpheme CLI Lite
---

# Project Management Workflow

The Morpheme CLI provides a suite of wrapper commands that streamline day-to-day project management, ensuring consistency and triggering built-in configurations (like automatically switching to FVM if defined in `morpheme.yaml`).

You can run any of these commands from the root of your `morpheme-flutter-lite` project.

## 1. Project Setup & Configuration (`create`, `ic-launcher`)

**Create a New Project**:
Bootstrap a new Flutter application pre-configured with the Morpheme Flutter Starter Kit. This establishes the Clean Architecture folder structure, `morpheme.yaml`, and baseline tools.
```bash
morpheme_lite create
# Options:
# -t, --tag               Clone specific tag version of starter kit (default: master)
# --application-id        Set custom application ID (defaults to "design.morpheme")
```

**Generate Launcher Icons**:
Deploy launcher icons systematically to platform-specific directories for a specified flavor (like Dev/Stag/Prod).
```bash
morpheme_lite ic-launcher
# Options:
# -f, --flavor            Select flavor apps (defaults to "dev")
```

## 2. Dependency Management (`get` & `clean`)

**Fetch Dependencies**:
Instead of remembering whether to run `flutter pub get` or `fvm flutter pub get`, use:
```bash
morpheme_lite get
# Options:
# --morpheme-yaml         Custom path to morpheme.yaml
# --[no-]l10n             Generate l10n first before running (defaults to on)
```

**Clean Build Cache**:
If your builds are failing due to stale cache, clean the project directories:
```bash
morpheme_lite clean
# Options:
# --morpheme-yaml         Custom path to morpheme.yaml
# -l, --[no-]remove-lock  Remove iOS Podfile.lock file for complete dependency refresh
```

## 3. Code Quality & Maintenance (`format`, `analyze`, `fix`, `unused-l10n`)

**Format Code**:
Ensure your entire Dart project adheres to standard formatting:
```bash
morpheme_lite format
# Options:
# -f, --feature-name      Format Dart files for a specific feature only
```

**Static Analysis**:
Run Dart analyzer to catch errors, dead code, or constraint violations before building:
```bash
morpheme_lite analyze
# Options:
# --morpheme-yaml         Custom path to morpheme.yaml
```

**Auto-Fix Issues**:
Automatically apply quick fixes and refactors suggested by Dart analyzer:
```bash
morpheme_lite fix
# Options:
# -f, --feature-name      Apply dart fix to specific feature
# --[no-]dry-run          Show what fixes would be applied without making changes
```

**Remove Unused Localizations**:
Detect and automatically report/remove unused localization keys from your Dart ARB files (optimized for large codebases).
```bash
morpheme_lite unused-l10n
# Options:
# --morpheme-yaml               Custom path to morpheme.yaml
# --[no-]filter-presentation    Filter .dart files to only presentation folders (defaults to on)
# --[no-]auto-remove            Automatically remove unused localization keys from ARB files
# -b, --[no-]backup             Create backup files (.arb.backup) before removing
# --[no-]confirm                Skip confirmation prompt when using --auto-remove
```

## 4. Running & Debugging (`run`)

**Launch the App**:
Run your Flutter app on an attached device or emulator using a specified flavor environment.
```bash
morpheme_lite run
# Options:
# --debug                 Build in debug mode (default)
# --profile               Build in profile mode
# --release               Build in release mode
# -c, --[no-]command-only Run only the command without executing it
# -f, --flavor            Select flavor apps (defaults to "dev")
# -t, --target            The main entry-point file (defaults to "lib/main.dart")
# --morpheme-yaml         Custom path to morpheme.yaml
# --[no-]l10n             Generate l10n first (defaults to on)
# -d, --device-id         Target device id or name
```

## 5. Testing & Coverage (`test`, `coverage`, `cucumber`)

**Run Unit/Widget Tests**:
Execute your comprehensive test suites (unit tests, widget tests) across the project:
```bash
morpheme_lite test
# Options:
# --morpheme-yaml         Custom path to morpheme.yaml
# --[no-]coverage         Whether to collect coverage information
# -r, --reporter          Test result output format (compact|expanded|failures-only|github|json|silent)
# --file-reporter         Save test results to file (e.g. "json:reports/tests.json")
```

**Run Integration Tests (BDD)**:
Execute behavioral integration tests derived directly from Gherkin `.feature` files, providing comprehensive reporting.
```bash
morpheme_lite cucumber
# Options:
# -f, --flavor            Select flavor apps (defaults to "dev")
# --morpheme-yaml         Custom path to morpheme.yaml
# --[no-]l10n             Generate l10n first (defaults to on)
# -d, --device-id         Target device id or name
```

**Generate Coverage Report**:
Run tests and generate an HTML coverage report, automatically excluding generated code (`*.g.dart`, `*.freezed.dart`, `locator.dart`) as defined in the `coverage/remove` blocks of your `morpheme.yaml`.
```bash
morpheme_lite coverage
# Options:
# --morpheme-yaml         Custom path to morpheme.yaml
# -r, --reporter          Test result output format
# --file-reporter         Save test results to file
```
