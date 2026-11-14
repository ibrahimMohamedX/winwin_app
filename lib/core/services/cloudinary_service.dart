import 'dart:io';
import 'package:dio/dio.dart';

class CloudinaryService {
  final String cloudName = "dpcaxftvw"; //! change your cloud name
  final String uploadPreset = "your_preset"; //! change your preset

  Future<String?> uploadImage(File imageFile) async {
    String url = "https://api.cloudinary.com/v1_1/$cloudName/image/upload";
    try {
      Dio dio = Dio();
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(imageFile.path),
        "upload_preset": uploadPreset,
      });

      var response = await dio.post(url, data: formData);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data['secure_url'];
      }
    } catch (e) {
      print("error when uploud one image: $e");
    }
    return null;
  }

  Future<List<String>> uploadMultipleImages(List<File> imageFiles) async {
    List<String> uploadedUrls = [];

    try {
      final uploadTasks = imageFiles.map((file) => uploadImage(file)).toList();

      final results = await Future.wait(uploadTasks);

      for (var url in results) {
        if (url != null) {
          uploadedUrls.add(url);
        }
      }

      print(
        "successful uploud ${uploadedUrls.length} image from ${imageFiles.length}",
      );
    } catch (e) {
      print("error when uploud multi image: $e");
    }

    return uploadedUrls;
  }
}

/* 
final ImagePicker _picker = ImagePicker();
List<File> selectedImages = [];
bool isLoading = false;

void pickImages() async {
  final List<XFile> images = await _picker.pickMultiImage();
  if (images.isNotEmpty) {
    setState(() {
      selectedImages = images.map((xFile) => File(xFile.path)).toList();
    });
  }
}

void startMultipleUpload() async {
  if (selectedImages.isEmpty) return;

  setState(() => isLoading = true);

  final cloudinary = CloudinaryService();
  List<String> imageUrls = await cloudinary.uploadMultipleImages(selectedImages);

  setState(() => isLoading = false);

  if (imageUrls.isNotEmpty) {
    print("الروابط الجاهزة للحفظ: $imageUrls");
  }
}
 */
