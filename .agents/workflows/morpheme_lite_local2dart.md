---
description: How to Generate SQLite Helpers using local2dart
---

# local2dart Generation Workflow

The `morpheme_lite local2dart` command automates the creation of a local embedded SQLite database layer for your flutter application. 

Instead of writing verbose SQL queries and creating complex Dart mappings manually, you define your database schemas in a YAML file, and the CLI automatically generates the necessary helpers, tables, and models.

## Step 1: Initialize local2dart Configuration
If you haven't used `local2dart` in your project yet, you first need to bootstrap its configuration files.

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the initialization command:
```bash
morpheme_lite local2dart init
```
**Result**: This will create a `local2dart` folder in your project root containing a `local2dart.yaml` setup file.

## Step 2: Define your Tables mapping in YAML
The `local2dart/local2dart.yaml` file acts as the blueprint for your SQLite database tables and columns.

1. Open `local2dart/local2dart.yaml`.
2. Define your schema structure (table names, their column types, constraints).

## Step 3: Run the Schema Generator
Once your yaml blueprint is defined:

1. Run the following command from your project root:
```bash
morpheme_lite local2dart
```

## Step 4: Utilize Generated SQLite Helpers
**Result**: The CLI reads your `local2dart.yaml`, automatically provisions the internal local2dart package (usually under `lib/core/packages/local2dart`), and generates all the heavily typed SQLite boilerplate.

This generated package handles:
- Creating/Migrating the SQLite `local2dart.db` instance.
- Providing ready-to-use CRUD (Create, Read, Update, Delete) Dart helper services tailored exactly to your defined columns.
- Typed Dart models explicitly mapped from the local SQFlite results.

You can now inject these services into your Data layer (Repositories) for local offline caching without ever writing raw `.sql` code yourself!
