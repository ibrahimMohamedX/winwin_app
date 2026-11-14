import 'package:WinWin/core/services/api/api_helper.dart';
import 'package:WinWin/core/services/api/domain/services/api_service.dart';
import 'package:WinWin/core/utils/models/base_model.dart';
import 'package:dio/dio.dart';

class CreateproductRemote {
  final ApiServices apiServices;
  CreateproductRemote(this.apiServices);

  //* create product
  Future<BaseModel> createProduct(Map<String, dynamic> data) async {
    final response = await apiServices.post(
      hasToken: true,
      EndPoints.createProduct,
      body: data,
    );
    return BaseModel.fromJson(response, (json) => json);
  }

  //* upload product images
  Future<List<int>> uploadProductImages(FormData formData) async {
    final response = await apiServices.post(
      hasToken: true,
      EndPoints.uploadImage,
      formData: formData,
    );

    final result = response as List;
    return result.map((img) => img['id'] as int).toList();
  }
}
