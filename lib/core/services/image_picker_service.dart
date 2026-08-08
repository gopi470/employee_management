import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class PickedImageData {
  final String path;
  final String name;
  final bool isMock;

  const PickedImageData({
    required this.path,
    required this.name,
    this.isMock = false,
  });
}

class ImagePickerService {
  ImagePickerService._();
  static final ImagePickerService instance = ImagePickerService._();

  final ImagePicker _picker = ImagePicker();

  Future<PickedImageData?> pickReceiptImage({ImageSource source = ImageSource.camera}) async {
    if (defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.linux) {
      return const PickedImageData(
        path: 'assets/images/mock_receipt.jpg',
        name: 'fuel_receipt_scan_2026.jpg',
        isMock: true,
      );
    }

    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        return PickedImageData(
          path: image.path,
          name: image.name,
          isMock: false,
        );
      }
      return null;
    } catch (_) {
      return const PickedImageData(
        path: 'assets/images/mock_receipt.jpg',
        name: 'fuel_receipt_scan_2026.jpg',
        isMock: true,
      );
    }
  }
}
