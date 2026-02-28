---
description: How to Generate API Endpoints using Morpheme CLI Lite
---

# Endpoint Generation Workflow

The `morpheme_lite endpoint` command reads your `json2dart.yaml` file to extract the `base_url` and `path` of your defined remote APIs. It then generates a centralized, strongly-typed endpoints class (`morpheme_endpoints.dart`) so developers do not have to hardcode URL strings or base URLs throughout the application.

## Step 1: Define the API in json2dart.yaml
Ensure your APIs are defined in `json2dart/json2dart.yaml` under the `remote` section. The generator looks specifically for the `base_url` and `path` variables.

1. Open `json2dart/json2dart.yaml`.
2. Define your environment URLs and remote endpoint paths:
```yaml
json2dart:
  environment_url:
    - &base_url BASE_URL

  remote:
    .login: &login
      base_url: *base_url
      path: /login
      # ... other configurations like method and body
    .register: &register
      base_url: *base_url
      path: /register
```

## Step 2: Run the Endpoint Generator
Once your yaml is prepared:

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command:
```bash
morpheme_lite endpoint
```

## Step 3: Utilize Generated Endpoints
**Result**: The CLI extracts the path and base URL configurations and generates the `lib/core/endpoints/morpheme_endpoints.dart` file.

The generated file safely handles environment injection (`const String.fromEnvironment`) and concatenates the path variables into ready-to-use `Uri` objects.

**Example Generated Output (`morpheme_endpoints.dart`)**:
```dart
abstract class MorphemeEndpoints {
  static Uri _createUriBaseUrl(String path) =>
      Uri.parse('${const String.fromEnvironment('BASE_URL')}$path');

  static Uri login = _createUriBaseUrl('/login');
  static Uri register = _createUriBaseUrl('/register');
}
```

Now, instead of typing string URLs manually into your API clients, you can safely reference the endpoint via `MorphemeEndpoints.login`. This tightly couples your environment configuration with your URL structures, preventing string-based typos and making URL changes centralized.
