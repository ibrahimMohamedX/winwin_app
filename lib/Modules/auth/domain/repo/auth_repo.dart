import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/core/services/api/domain/remote/api_response.dart';
import 'package:WinWin/core/utils/models/base_model.dart';
import 'package:dio/dio.dart';

abstract class AuthRepo {
  // Future<BaseModel<UserEntitie>> login(String email, String password);
  // Future<BaseModel<UserEntitie>> signup(String email, String password);
  Future<ApiResponse<BaseModel<List<SellerEntitiy>>>> getAllUsers();
  Future<ApiResponse<BaseModel<SellerEntitiy>>> createUser(
    Map<String, dynamic> data,
  );
  Future<ApiResponse<BaseModel<SellerEntitiy>>> getSellerById(int id);
  Future<ApiResponse<BaseModel<SellerEntitiy>>> updateSeller(
    Map<String, dynamic> data,
    int id,
  );
  Future<ApiResponse<List<int>>> uploadUserImage(FormData formdata);
}
