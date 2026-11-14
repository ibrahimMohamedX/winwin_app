import 'package:hive_flutter/hive_flutter.dart';

part 'product_feature_entitie.g.dart';

@HiveType(typeId: 2)
class ProductFeatureEntitie extends HiveObject {
  @override
  @HiveField(0)
  final String key;
  @HiveField(1)
  final String value;

  ProductFeatureEntitie({required this.key, required this.value});

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'value': value,
    };
  }

  factory ProductFeatureEntitie.fromJson(Map<String, dynamic> json) {
    return ProductFeatureEntitie(
      key: json['key'] as String,
      value: json['value'] as String,
    );
  }
}
