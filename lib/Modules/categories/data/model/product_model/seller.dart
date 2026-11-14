import 'package:WinWin/Modules/auth/data/model/user_model/user_model.dart';

class Seller {
  SellerModel? data;

  Seller({this.data});

  factory Seller.fromJson(Map<String, dynamic> json) => Seller(
    data: json['data'] == null
        ? null
        : SellerModel.fromJson(json['data'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {'data': data?.toJson()};
}
