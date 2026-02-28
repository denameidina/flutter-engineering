---
description: How to Configure Firebase using Morpheme CLI Lite
---

# Firebase Integration Workflow

The `morpheme_lite firebase` command automates Firebase integration across your different project environments. Under the hood, this command leverages the official **FlutterFire CLI** to retrieve and generate your Firebase configuration files (`firebase_options.dart`).

It supports two authorization methods: using the credentials JSON file locally, or declaring a CI token in the `morpheme.yaml`.

## Step 1: Configure Firebase Projects
Before running the command, you need to map your Firebase projects to your app flavors.

1. Open `morpheme.yaml` in the root of your project.
2. Uncomment the `firebase:` block and paste the correct `project_id` for your environments.

```yaml
firebase:
  dev:
    project_id: "morpheme_lite-dev"
    token: "YOUR FIREBASE TOKEN" # Optional: if omitted, you must log in via CLI or use google creds
  stag:
    project_id: "morpheme_lite-stag"
    token: "YOUR FIREBASE TOKEN"
  prod:
    project_id: "morpheme_lite-prod"
    token: "YOUR FIREBASE TOKEN"
```

### Authorization Options
- **Method A (Token)**: Generate a Firebase CI token via `firebase login:ci` and paste it into the `token` fields above.
- **Method B (Google Credentials)**: Ensure your local environment is authenticated with Google Cloud/Firebase CLI. If no token is provided in `morpheme.yaml`, the CLI defaults to this method.

## Step 2: Run the Firebase Generator
Once your project IDs are set up:

1. Open your terminal in the root of your `morpheme-flutter-lite` project.
2. Run the following command:
```bash
morpheme_lite firebase
```

## Step 3: Utilize the Generated Configurations
**Result**: The Morpheme CLI invokes `flutterfire configure` for each flavor defined in your yaml block. 

It handles assigning the correct Android/iOS application IDs and generates environment-specific Firebase options (typically placed as `firebase_options_[flavor].dart` or inside your `lib/core/firebase/` directory). 

This completely removes the manual hassle of downloading `google-services.json` or `GoogleService-Info.plist` files manually through the Firebase console.
