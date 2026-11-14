import 'package:WinWin/core/services/api/domain/remote/api_response.dart';
import 'package:WinWin/core/utils/models/base_model.dart';
import 'package:dio/dio.dart';

abstract class CreateProductRepo {
  Future<ApiResponse<BaseModel>> createProduct(Map<String, dynamic> data);
  Future<ApiResponse<List<int>>> getUploadedImages(FormData formData);
}
