---
description: How to Generate API Layers using json2dart
---

# json2dart Generation Workflow

The `morpheme_lite json2dart` command is the core generator for binding your backend APIs to your Morpheme project. By defining your API schemas in `json2dart/json2dart.yaml`, the CLI completely generates the Data Layer, Domain Layer, and Presentation Blocs.

> [!IMPORTANT]
> **Core Principle**: 1 Bloc is generated and implemented for 1 API endpoint.

## Step 1: Define the API Schema
The `json2dart.yaml` file acts as the blueprint for your APIs.

1. Open `json2dart/json2dart.yaml`.
2. Review the structure. The hierarchy is strictly mapped as:
   `node 1`: Feature Name
   `node 2`: Page Name
   `node 3`: API Name

**Example Configuration**:
```yaml
json2dart:
  api: true
  endpoint: true
  
  remote:
    .login: &login
      base_url: *base_url
      path: /login
      method: post
      body: json2dart/json/auth/body/login_body.json
      response: json2dart/json/auth/response/login_response.json
      cache_strategy: just_async

# Hierarchy Mapping: Feature -> Page -> API
auth:
  login:
    login: *login
```

## Step 2: Run the Generator
Depending on your need, you can generate the layers for a specific API, an entire feature, or globally.

1. **For a specific Feature and Page (Recommended)**:
```bash
morpheme_lite json2dart -f <feature_name> -p <page_name>
```
*(e.g., `morpheme_lite json2dart -f auth -p login`)*

2. **For an entire Feature**:
```bash
morpheme_lite json2dart -f <feature_name>
```

3. **Globally for all Features**:
```bash
morpheme_lite json2dart
```

## Step 3: Utilize the Generated Code
**Result**: Running this command automatically constructs the following inside your `lib/features/<feature_name>/` directory:

- **Data Layer**: API Models, Data Sources (HTTP clients), Repository Implementations.
- **Domain Layer**: Entities, Use Cases, Repository Interfaces.
- **Presentation Layer**: Automatically generates the `Bloc` ready for use, implemented down to the Cubit level.

**Developer Focus**:
Because the data fetching, domain mapping, and bloc state management are entirely generated for that specific API, the developer directly focuses **only on the business logic** in the Cubit and UI slicing in the Page widgets.
