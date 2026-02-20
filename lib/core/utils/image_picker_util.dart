import 'dart:io';

import 'package:image_picker/image_picker.dart';

abstract class ImagePickerUtil {
  static Future<File?> pickImageFromCamera() async {
    final ImagePicker picker = ImagePicker();
    final XFile? result = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 720,
      maxHeight: 720,
      preferredCameraDevice: CameraDevice.front,
    );

    if (result != null) {
      return File(result.path);
    }
    return null;
  }

  static Future<File?> pickImageFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? result = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 720,
      maxHeight: 720,
    );

    if (result != null) {
      return File(result.path);
    }
    return null;
  }
}
