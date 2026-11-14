import 'package:WinWin/Modules/auth/data/model/user_model/user_model.dart';
import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/core/services/api/api_helper.dart';
import 'package:WinWin/core/services/api/domain/services/api_service.dart';
import 'package:WinWin/core/utils/models/base_model.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRemoteDataSource {
  final ApiServices _api;

  AuthRemoteDataSource(this._api);

  Future<SellerEntitiy> logIn(String email, String password) async {
    final userCredentail = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    final user = userCredentail.user;
    return SellerEntitiy(
      id: null,
      firebaseId: user?.uid ?? '',
      email: user?.email ?? '',
      name: user?.displayName ?? '',
      address: null,
      whatsappNumber: null,
      phoneNumber: null,
      governorate: null,
      createAt: null,
      isVerified: null,
      soldItems: null,
      products: null,
      image: null,
      bgImage: null,
      nationalIdImage: null,
    );
  }

  Future<SellerEntitiy> signUp(String email, String password) async {
    final userCredentail = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    final user = userCredentail.user;
    return SellerEntitiy(
      id: null,
      firebaseId: user?.uid ?? '',
      email: user?.email ?? '',
      name: user?.displayName ?? '',
      address: null,
      whatsappNumber: null,
      phoneNumber: null,
      governorate: null,
      createAt: null,
      isVerified: null,
      soldItems: null,
      products: null,
      image: null,
      bgImage: null,
      nationalIdImage: null,
    );
  }

  Future<BaseModel<List<SellerEntitiy>>> getAllUsers() async {
    final response = await _api.get(EndPoints.logIn);
    return BaseModel.fromJson(response, (json) {
      final result = json as List;
      return result.map((e) => SellerModel.fromJson(e).toEntity()).toList();
    });
  }

  Future<BaseModel<SellerEntitiy>> createUser(Map<String, dynamic> data) async {
    final response = await _api.post(EndPoints.createSeller, body: data);
    return BaseModel.fromJson(response, (json) {
      return SellerModel.fromJson(json).toEntity();
    });
  }

  Future<BaseModel<SellerEntitiy>> getSellerById(int id) async {
    final response = await _api.get(EndPoints.getSellerById(id));
    return BaseModel.fromJson(response, (json) {
      return SellerModel.fromJson(json).toEntity();
    });
  }

  Future<BaseModel<SellerEntitiy>> updateSeller(
    Map<String, dynamic> data,
    int id,
  ) async {
    // if (seller.id == null) return BaseModel<SellerEntitiy>(result: null);
    final response = await _api.put(
      EndPoints.updateSeller(id),
      hasToken: true,
      // body: SellerModel().toojson(seller),
      body: data,
    );
    return BaseModel.fromJson(response, (json) {
      return SellerModel.fromJson(json).toEntity();
    });
  }

  //* upload product images
  Future<List<int>> UploadUserImages(FormData formData) async {
    final response = await _api.post(EndPoints.uploadImage, formData: formData);

    final result = response as List;
    return result.map((img) => img['id'] as int).toList();
  }
}
