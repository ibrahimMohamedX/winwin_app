import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/core/services/api/domain/remote/api_response.dart';
import 'package:WinWin/core/utils/models/base_model.dart';

abstract class ProductRepo {
  Future<ApiResponse<BaseModel<List<ProductEntite>>>> getAllProduct();
}
