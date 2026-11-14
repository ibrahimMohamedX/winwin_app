import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/categories/domain/entitie/product_feature_entitie.dart';
import 'package:hive/hive.dart';

part 'product_entite.g.dart';

@HiveType(typeId: 0)
class ProductEntite extends HiveObject {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final List<String> images;
  @HiveField(2)
  final String title;
  @HiveField(3)
  final String? description;
  @HiveField(4)
  final double price;
  @HiveField(5)
  final String category;
  @HiveField(6)
  final String? date;
  @HiveField(7)
  final String condition;
  @HiveField(8)
  final bool isSold;
  @HiveField(9)
  final List<ProductFeatureEntitie>? features;
  @HiveField(10)
  final SellerEntitiy? auther;
  @HiveField(11)
  final bool isfav;

  ProductEntite({
    required this.id,
    required this.images,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.date,
    required this.condition,
    required this.isSold,
    required this.features,
    required this.auther,
    this.isfav = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'images': images,
      'title': title,
      'description': description,
      'price': price,
      'category': category,
      'date': date,
      'condition': condition,
      'isSold': isSold,
      'features': features?.map((e) => e.toJson()).toList(),
      'auther': auther?.toJson(),
      'isfav': isfav,
    };
  }

  factory ProductEntite.fromJson(Map<String, dynamic> json) {
    return ProductEntite(
      id: json['id'] as int,
      images: List<String>.from(json['images'] as List),
      title: json['title'] as String,
      description: json['description'] as String?,
      price: json['price'] as double,
      category: json['category'] as String,
      date: json['date'] as String?,
      condition: json['condition'] as String,
      isSold: json['isSold'] as bool,
      features: json['features'] != null
          ? (json['features'] as List)
              .map((e) => ProductFeatureEntitie.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
      auther: json['auther'] != null
          ? SellerEntitiy.fromJson(json['auther'] as Map<String, dynamic>)
          : null,
      isfav: json['isfav'] as bool? ?? true,
    );
  }

  // factory ProductEntite.fromJson(Map<String, dynamic> json) {
  //   return ProductEntite(
  //     id: json['id'] ?? -1,
  //     images: json['attributes']['images']['data'].map((e) => e['attributes']['formats']['url']).toList() ?? [],
  //     title: json['attributes']['title'] ?? '',
  //     description: json['attributes']['description'] ?? '',
  //     price: json['attributes']['price'] ?? 0.0,
  //     category: json['attributes']['category'] ?? '',
  //     date: json['attributes']['createdAt'] ?? '',
  //     condition: json['attributes']['condition'] ?? '',
  //     isSold: json['attributes']['isSold'] ?? false,
  //     auther: UserEntitie(
  //       id: json['attributes']['seller']['data']['id'] ?? -1,
  //       image: json['attributes']['seller']['data']['attributes']['image'] ?? '',
  //       bgImage: bgImage,
  //       firebaseId: firebaseId,
  //       email: email,
  //       name: name,
  //       address: address,
  //       whatsappNumber: whatsappNumber,
  //       phoneNumber: phoneNumber,
  //       governorate: governorate,
  //       createAt: createAt,
  //       isVerified: isVerified,
  //       soldItems: soldItems,
  //     ),
  //     features: json['specifications'],
  //   );
  // }
}
