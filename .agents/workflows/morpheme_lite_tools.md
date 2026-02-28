---
description: How to Use the Utility Tools in Morpheme CLI Lite
---

# Utility Tools Workflow

The "Tools" category in Morpheme CLI Lite provides standalone commands that assist with environment validation, project initialization, version upgrading, and bulk file renaming.

These commands can be run from your terminal to maintain your development environment or bootstrap new setups.

## 1. Environment Validation (`doctor`)

Use the `doctor` command to quickly inspect the current state of your installed tooling, verifying that Flutter, Dart, and Morpheme CLI Lite are correctly set up on your machine.
```bash
morpheme_lite doctor
```

## 2. Project Initialization (`init`)

If you are incorporating Morpheme CLI Lite into a pre-existing Flutter project, you can use the `init` command to bootstrap the necessary `morpheme.yaml` and foundational configurations.
```bash
morpheme_lite init
# Options:
# --app-name=<name>                   The application name used in configuration (default: "morpheme_lite")
# --application-id=<com.example.app>  The base application identifier (default: "design.morpheme_lite")
```

## 3. Bulk File Renaming (`rename`)

A powerful utility to enforce consistent file naming conventions. It automatically converts specified files to `snake_case` while allowing you to dynamically append prefixes or suffixes.
```bash
morpheme_lite rename
# Options:
# -p, --prefix=<prefix>         Add prefix to filename (e.g., "test_" -> "test_filename")
# -s, --suffix=<suffix>         Add suffix to filename (e.g., "_test" -> "filename_test")
# -g, --glob-pattern=<pattern>  Glob pattern to match files (defaults to "*", e.g. "*.dart")
# -n, --dry-run                 Show what would be renamed WITHOUT actually renaming files (Safety first!)
# -v, --verbose                 Show detailed information about the renaming process
```
*Tip: Always use the `--dry-run` flag first to ensure your glob pattern doesn't rename unintended files!*

## 4. Upgrading the CLI (`upgrade`)

Ensure you are always running the latest version of the Morpheme CLI Lite to receive bug fixes and new generators.
```bash
morpheme_lite upgrade
# Options:
# -f, --force                   Force upgrade even if already on the latest version
# -v, --verbose                 Show detailed output during the upgrade process
```
