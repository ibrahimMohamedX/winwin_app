import 'package:WinWin/Modules/main/data/resource/createproduct_remote.dart';
import 'package:WinWin/Modules/main/domain/repo/createProduct_repo.dart';
import 'package:WinWin/core/services/api/domain/error_handler/network_exceptions.dart';
import 'package:WinWin/core/services/api/domain/remote/api_response.dart';
import 'package:WinWin/core/utils/models/base_model.dart';
import 'package:dio/src/form_data.dart';

class CreateproductRepoImpl implements CreateProductRepo {
  final CreateproductRemote remote;
  CreateproductRepoImpl(this.remote);
  @override
  Future<ApiResponse<BaseModel<dynamic>>> createProduct(
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await remote.createProduct(data);
      return ApiResponse.success(response);
    } catch (e, stacktrace) {
      print("❌ Error in create product Repository: $e");
      print("🔍 Stacktrace: $stacktrace");
      return ApiResponse.failure(NetworkExceptions.getException(e));
    }
  }

  @override
  Future<ApiResponse<List<int>>> getUploadedImages(FormData formData) async {
    try {
      final response = await remote.uploadProductImages(formData);
      return ApiResponse.success(response);
    } catch (e, stacktrace) {
      print("❌ Error in update product image Repository: $e");
      print("🔍 Stacktrace: $stacktrace");
      return ApiResponse.failure(NetworkExceptions.getException(e));
    }
  }
}
