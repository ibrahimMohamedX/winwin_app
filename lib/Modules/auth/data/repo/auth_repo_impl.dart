import 'dart:developer';

import 'package:WinWin/Modules/auth/data/resources/auth_remote_datasource.dart';
import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/auth/domain/repo/auth_repo.dart';
import 'package:WinWin/core/services/api/domain/error_handler/network_exceptions.dart';
import 'package:WinWin/core/services/api/domain/remote/api_response.dart';
import 'package:WinWin/core/utils/models/base_model.dart';
import 'package:dio/dio.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepoImpl({required AuthRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  @override
  Future<ApiResponse<BaseModel<List<SellerEntitiy>>>> getAllUsers() async {
    try {
      final response = await _remoteDataSource.getAllUsers();
      return ApiResponse.success(response);
    } catch (e, stacktrace) {
      log("❌ Error in getallusers Repository: $e");
      log("🔍 Stacktrace: $stacktrace");
      return ApiResponse.failure(NetworkExceptions.getException(e));
    }
  }

  @override
  Future<ApiResponse<BaseModel<SellerEntitiy>>> createUser(
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await _remoteDataSource.createUser(data);
      return ApiResponse.success(response);
    } catch (e, stacktrace) {
      log("❌ Error in signupwithStrapi Repository: $e");
      log("🔍 Stacktrace: $stacktrace");
      return ApiResponse.failure(NetworkExceptions.getException(e));
    }
  }

  @override
  Future<ApiResponse<BaseModel<SellerEntitiy>>> getSellerById(int id) async {
    try {
      final response = await _remoteDataSource.getSellerById(id);
      return ApiResponse.success(response);
    } catch (e, stacktrace) {
      log("❌ Error in get seller by id Repository: $e");
      log("🔍 Stacktrace: $stacktrace");
      return ApiResponse.failure(NetworkExceptions.getException(e));
    }
  }

  @override
  Future<ApiResponse<BaseModel<SellerEntitiy>>> updateSeller(
    Map<String, dynamic> data,
    int id,
  ) async {
    try {
      final response = await _remoteDataSource.updateSeller(data, id);
      return ApiResponse.success(response);
    } catch (e, stacktrace) {
      log("❌ Error in update seller Repository: $e");
      log("🔍 Stacktrace: $stacktrace");
      return ApiResponse.failure(NetworkExceptions.getException(e));
    }
  }

  @override
  Future<ApiResponse<List<int>>> uploadUserImage(FormData formdata) async {
    try {
      final response = await _remoteDataSource.UploadUserImages(formdata);
      return ApiResponse.success(response);
    } catch (e, stacktrace) {
      log("❌ Error in update user image Repository: $e");
      log("🔍 Stacktrace: $stacktrace");
      return ApiResponse.failure(NetworkExceptions.getException(e));
    }
  }
}
