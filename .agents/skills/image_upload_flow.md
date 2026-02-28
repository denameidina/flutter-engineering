---
name: Image Upload Flow
description: End-to-end image picking (camera/gallery) and uploading via multipart API using UploadFileBody, with context.showMyBottomSheet and Cubit integration.
references:
  - .agents/rules/cubit_and_state_management.md
  - .agents/rules/error_handling_and_logging.md
  - .agents/skills/bloc_to_ui_wiring.md
last_verified: 2026-02-23
---

# Skill: Image Upload Flow

This skill guides you through implementing image picking (camera or gallery) and uploading via the project's multipart upload API — integrated with **Rule 12 (Cubit & State Management)**, **Rule 5 (Error Handling)**, and using `context.showMyBottomSheet` from `build_context_extension.dart`.

## Context
Use this skill when:
- The USER asks "Add photo upload", "Pick image from camera", or "Upload an avatar."
- A feature needs camera/gallery image selection and sending to an API.

## Prerequisites

Add `image_picker` to `pubspec.yaml`:

```yaml
dependencies:
  image_picker: ^1.1.2
```

For iOS, add to `ios/Runner/Info.plist`:
```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access to take photos</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need gallery access to select photos</string>
```

---

## Step 1: Create Image Picker Utility

Create a reusable utility at `lib/core/utils/image_picker_util.dart`:

```dart
import 'dart:io';

import 'package:image_picker/image_picker.dart';

abstract final class ImagePickerUtil {
  static final _picker = ImagePicker();

  /// Pick from camera
  static Future<File?> pickImageFromCamera({int imageQuality = 80}) async {
    final xFile = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: imageQuality,
    );
    return xFile != null ? File(xFile.path) : null;
  }

  /// Pick from gallery
  static Future<File?> pickImageFromGallery({int imageQuality = 80}) async {
    final xFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: imageQuality,
    );
    return xFile != null ? File(xFile.path) : null;
  }

  /// Pick multiple images from gallery
  static Future<List<File>> pickMultipleFromGallery({
    int imageQuality = 80,
  }) async {
    final xFiles = await _picker.pickMultiImage(imageQuality: imageQuality);
    return xFiles.map((xFile) => File(xFile.path)).toList();
  }
}
```

---

## Step 2: json2dart Multipart Endpoint

The upload endpoint uses `method: multipart` in `json2dart.yaml`:

```yaml
.upload_file: &upload_file
  base_url: *base_url
  path: /api/v1/utils/upload
  method: multipart
  body: json2dart/json/utils/body/upload_file_body.json
  response: json2dart/json/utils/response/upload_file_response.json
  cache_strategy: just_async
```

This generates `UploadFileBody` with a `files` field of type `Map<String, List<File>>`:

```dart
class UploadFileBody extends Equatable {
  const UploadFileBody({this.rawBody, this.files, this.type});

  final Map<String, dynamic>? rawBody;
  final Map<String, List<File>>? files;
  final String? type;
  // ...
}
```

---

## Step 3: Wire in the Cubit

Follow the real project pattern (from `verify_attendance_cubit.dart`).
*(Ensure the `UploadFileBloc` is injected and registered in `blocProviders`, `blocListeners`, and `dispose` as documented in `bloc_to_ui_wiring.md`)*.

```dart
class UploadAvatarCubit extends MorphemeCubit<UploadAvatarStateCubit> {
  UploadAvatarCubit({required this.uploadFileBloc})
      : super(const UploadAvatarStateCubit());

  // 1. Constructor
  final UploadFileBloc uploadFileBloc;

  // 5. UI Action Methods

  /// Camera only — direct pick
  void onTakePhotoPressed(BuildContext context) async {
    final image = await ImagePickerUtil.pickImageFromCamera();
    if (image != null) fetchUploadFile(image);
  }

  /// Gallery only — direct pick
  void onPickPhotoPressed(BuildContext context) async {
    final image = await ImagePickerUtil.pickImageFromGallery();
    if (image != null) fetchUploadFile(image);
  }

  /// Camera + Gallery choice — show bottom sheet
  void onSelectPhotoPressed(BuildContext context) async {
    context.showMyBottomSheet(
      title: context.s.selectPhoto,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: Text(context.s.camera),
            onTap: () {
              Navigator.pop(context);
              onTakePhotoPressed(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: Text(context.s.gallery),
            onTap: () {
              Navigator.pop(context);
              onPickPhotoPressed(context);
            },
          ),
        ],
      ),
    );
  }

  // 7. API Triggers
  void fetchUploadFile(File file) {
    uploadFileBloc.add(
      FetchUploadFile(
        UploadFileBody(
          files: {
            'image': [file],
          },
          type: 'avatar',  // Specify the upload type
        ),
      ),
    );
  }

  // 8. API Listeners
  void listenerUploadFileBloc(
    BuildContext context,
    UploadFileState state,
  ) {
    state.when(
      onFailed: (state) => state.failure.showSnackbar(context),
      onSuccess: (state) {
        final url = state.data.data?.url;
        emit(this.state.copyWith(uploadedUrl: url));
      },
    );
  }
}
```

### Key Pattern: Upload → Get URL → Use in Next API Call

The upload endpoint returns a URL. Store it in state and use it when submitting the form:

```dart
// After upload succeeds, the URL is in state.uploadedUrl
// Use it in the final submit body:
void fetchSubmitForm() {
  submitBloc.add(
    FetchSubmit(
      SubmitBody(
        photoUrl: state.uploadedUrl,
        // ... other fields
      ),
    ),
  );
}
```

---

## Step 4: Cubit State

```dart
part of 'upload_avatar_cubit.dart';

class UploadAvatarStateCubit extends Equatable {
  const UploadAvatarStateCubit({
    this.imageFile,
    this.uploadedUrl,
  });

  final File? imageFile;
  final String? uploadedUrl;

  UploadAvatarStateCubit copyWith({
    File? imageFile,
    String? uploadedUrl,
  }) {
    return UploadAvatarStateCubit(
      imageFile: imageFile ?? this.imageFile,
      uploadedUrl: uploadedUrl ?? this.uploadedUrl,
    );
  }

  @override
  List<Object?> get props => [imageFile?.path, uploadedUrl];
}
```

---

## Step 5: UI Section

```dart
// widgets/upload_avatar_section.dart
class UploadAvatarSection extends StatelessWidget {
  const UploadAvatarSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<UploadFileBloc>().state.isLoading;
    final imageFile = context.select(
      (UploadAvatarCubit cubit) => cubit.state.imageFile,
    );

    return Skeletonizer(
      enabled: isLoading,
      child: Column(
        children: [
          // Image preview
          GestureDetector(
            onTap: () => context.read<UploadAvatarCubit>()
                .onSelectPhotoPressed(context),
            child: CircleAvatar(
               radius: ConstantSizes.s48,
               backgroundImage: imageFile != null
                   ? FileImage(imageFile)
                   : null,
               child: imageFile == null
                   ? const Icon(Icons.camera_alt, size: ConstantSizes.s32)
                   : null,
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## Decision Guide

| Scenario | Approach |
|---|---|
| Camera only (e.g., attendance selfie) | `ImagePickerUtil.pickImageFromCamera()` directly |
| Gallery only (e.g., select existing photo) | `ImagePickerUtil.pickImageFromGallery()` |
| Camera + Gallery choice | `context.showMyBottomSheet` with both options |
| Upload to API | `UploadFileBody(files: {'image': [file]}, type: '...')` |
| Use uploaded URL later | Store `state.data.data?.url` in Cubit state, pass to form submit |
| Preview before upload | Store `File` in Cubit state, show with `FileImage` |
| Multiple images | `ImagePickerUtil.pickMultipleFromGallery()` |
