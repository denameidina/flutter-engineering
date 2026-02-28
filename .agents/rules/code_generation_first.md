---
description: Always prioritize using Morpheme CLI code generators over writing boilerplate code manually.
priority: High
---

# Rule 1: Code Generation First

When working with the `morpheme-flutter-lite` project, you MUST prioritize the absolute use of `morpheme_lite` CLI generators. **DO NOT** manually create boilerplate files, folders, or architecture layers if a CLI command exists to do it for you.

## Core Directives

### 1. Creating Architecture Scaffolding
- **NEVER** manually create a new Clean Architecture folder structure (`presentation`, `domain`, `data`, `routes.dart`, `locator.dart` wiring).
- **ALWAYS** use `morpheme_lite feature <name>` to scaffold an entire feature module.
- **ALWAYS** use `morpheme_lite page <page_name> -f <feature_name>` to automatically generate the Presentation layer (Page and Cubit) and inject it into the router/locator safely.

### 2. Creating API, Data, and Domain Layers
- **NEVER** manually create `RepositoryImpl`, `RemoteDataSource`, `Entities`, `Models`, or `UseCases` from scratch.
- **ALWAYS** define the API schema hierarchy inside `json2dart/json2dart.yaml`.
- **ALWAYS** run `morpheme_lite json2dart -f <feature_name> -p <page_name>` to perfectly generate the *entire* vertical slice (Data layer, Domain layer, and Presentation Bloc implementation) for that specific API endpoint.

### 3. Creating Local / Offline Databases
- **NEVER** write raw `.sql` creation string tables manually.
- **NEVER** manually map `Map<String, dynamic>` to local SQFlite entities.
- **ALWAYS** define your schemas inside `local2dart/local2dart.yaml`.
- **ALWAYS** run `morpheme_lite local2dart` to generate the strongly-typed CRUD services, SQLite helpers, and Models inside `lib/core/packages/local2dart/`.

### 4. Updating URI Configurations
- **NEVER** hardcode string URL paths inside API clients (e.g., `final url = 'https://reqres.in/api/login'`).
- **ALWAYS** ensure your yaml paths are mapped and run `morpheme_lite endpoint` so that the `Uri` objects are centrally generated inside `lib/core/endpoints/morpheme_endpoints.dart`.

### Summary
If an action requires a repetitive pattern (routing, injection, layer mapping), consult the Morpheme CLI Lite commands first. Your focus as an AI should be on filling out unique **Business Logic** and custom **UI Slicing**, while letting the CLI handle the boilerplate architecture.
