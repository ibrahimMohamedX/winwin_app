import 'package:WinWin/Modules/categories/data/remote/remote_product_repo.dart';
import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/Modules/categories/domain/repos/product_repo.dart';
import 'package:WinWin/core/services/api/domain/error_handler/network_exceptions.dart';
import 'package:WinWin/core/services/api/domain/remote/api_response.dart';
import 'package:WinWin/core/utils/models/base_model.dart';

class ProductRepoImpl implements ProductRepo {
  final RemoteProductRepo remoteProductRepo;

  ProductRepoImpl(this.remoteProductRepo);

  @override
  Future<ApiResponse<BaseModel<List<ProductEntite>>>> getAllProduct() async {
    try {
      final response = await remoteProductRepo.getAllProduct();
      return ApiResponse.success(response);
    } catch (e, stacktrace) {
      print("❌ Error in Allchecks Repository: $e");
      print("🔍 Stacktrace: $stacktrace");
      return ApiResponse.failure(NetworkExceptions.getException(e));
    }
  }
}
