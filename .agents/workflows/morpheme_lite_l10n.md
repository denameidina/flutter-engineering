---
description: How to Generate Localizations (l10n) using Morpheme CLI Lite
---

# Localization Generation Workflow

The `morpheme_lite l10n` command automates multi-language support by converting your standalone or categorized `.arb` files into strongly typed Dart classes (`S.of(context)`).

Morpheme Lite supports **two different methods** for structuring your translation files in the `assets/l10n/` directory.

## Step 1: Prepare `.arb` Files

Navigate to your `assets/l10n` directory (as configured in `morpheme.yaml`). You can structure your translations in one of two ways:

### Method 1: Flat File Structure (Standard)
This is the default approach where each language translates to a single `.arb` file containing all application strings.
- **Naming Rule**: The file name MUST be the exact locale code.
```text
assets/
└── l10n/
    ├── en.arb   # Contains all English strings
    └── id.arb   # Contains all Indonesian strings
```

### Method 2: Directory Segregation (Advanced/Modular)
For large applications, you can split your `.arb` files by feature or domain, placing them inside a folder named after the locale code. During generation, the CLI will automatically **merge** all `.arb` files within the locale folder into a single temporary flat file (essentially mimicking Method 1) before generating the Dart code.
- **Naming Rule**: The directory name MUST be the exact locale code.
```text
assets/
└── l10n/
    ├── en/
    │   ├── auth.arb
    │   └── common.arb
    └── id/
        ├── auth.arb
        └── common.arb
```

## Step 2: Run the Generator
Once your translation keys are set up:

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command:
```bash
morpheme_lite l10n
```

## Step 3: Utilize Generated Localizations
**Result**: The CLI merges the files (if using Method 2), processes them, and generates the strongly typed localization definitions inside `lib/core/l10n/` (specifically, `s.dart` or whatever is defined in `morpheme.yaml`).

You can now safely access your translations anywhere in your codebase using the `context.s` extension, avoiding typos in string keys completely!
```dart
Text(context.s.helloWorld)
```
