---
description: How to Generate Configuration Files using Morpheme CLI Lite
---

# Configuration Generation Workflow

The `morpheme_lite config` command automates the setup of IDE configurations (specifically for VSCode and Android Studio/IntelliJ) by generating `.vscode` and `.idea` folders. This ensures your development environments have the correct launch configurations, build flavors, and debugging tools ready to go instantly.

## Step 1: Define Flavors in `morpheme.yaml`
The CLI automatically reads the `flavor` section defined in your `morpheme.yaml` setting to construct the environments.

1. Open `morpheme.yaml` in the root of your project.
2. Ensure your `flavor` environments (e.g., `dev`, `stag`, `prod`) and their associated variables are defined correctly.

## Step 2: Run the Config Generator
Once your `morpheme.yaml` is configured:

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command:
```bash
morpheme_lite config
```

## Step 3: Utilize the Configurations
**Result**: The CLI will generate the `.vscode` and `.idea` directories explicitly configured for your Flutter environments.

### VSCode Workspaces (`.vscode/`)
It generates necessary files like `launch.json` and `tasks.json`. 
- **Launch Configurations**: Automatically provides pre-configured run templates for all your multi-environment flavors (e.g., `Dev`, `Stag`, `Prod`) across different run modes (`Debug`, `Profile`, `Release`).
- **Dart Defines**: Each configuration automatically injects the required `--dart-define` arguments (like `FLAVOR`, `APP_NAME`, `ANDROID_APPLICATION_ID`, and `BASE_URL`).

*Example Usage in VSCode*: Go to your Run & Debug panel, and you will see drop-down options like **Morpheme Debug Dev** or **Morpheme Release Prod** ready to be launched with one click.

### IntelliJ / Android Studio (`.idea/`)
It generates the `.idea/runConfigurations/` directory containing identical XML launch configurations for developers using JetBrains IDEs.

*Example Usage in Android Studio*: Click the run configuration dropdown next to the green play button, and select your target environment and mode.

## Summary
By running `morpheme_lite config` once, your entire team will have synchronized boilerplate IDE configurations for debugging, profiling, and releasing across all your application environments.
