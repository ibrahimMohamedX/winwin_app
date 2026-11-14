import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ImageService {
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickSingleImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 50,
      );
      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      print("Error picking single image: $e");
      return null;
    }
  }

  Future<List<File>> pickMultipleImages() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage(imageQuality: 50);
      if (images.isNotEmpty) {
        return images.map((image) => File(image.path)).toList();
      }
      return [];
    } catch (e) {
      print("Error picking multiple images: $e");
      return [];
    }
  }
}
