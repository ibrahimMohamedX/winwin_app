import 'package:WinWin/Modules/categories/data/model/product_model/product_model.dart';
import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/core/services/api/api_helper.dart';
import 'package:WinWin/core/services/api/domain/services/api_service.dart';
import 'package:WinWin/core/utils/models/base_model.dart';

class RemoteProductRepo {
  final ApiServices _api;

  RemoteProductRepo({required ApiServices api}) : _api = api;

  Future<BaseModel<List<ProductEntite>>> getAllProduct() async {
    final response = await _api.get(EndPoints.getProducts, hasToken: true);
    return BaseModel.fromJson(response, (json) {
      final result = json as List;
      return result.map((e) => ProductModel.fromJson(e).toEntity()).toList();
    });
  }
}
