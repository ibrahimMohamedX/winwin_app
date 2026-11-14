import 'package:WinWin/Modules/auth/data/model/user_model/datum.dart';

class Products {
  final List<Datum>? data;

  const Products({this.data});

  factory Products.fromJson(Map<String, dynamic> json) => Products(
    data: (json['data'] as List<dynamic>?)
        ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'data': data?.map((e) => e.toJson()).toList(),
  };

  Products copyWith({List<Datum>? data}) {
    return Products(data: data ?? this.data);
  }
}
