import 'package:WinWin/Modules/auth/domain/entities/review_entitie.dart';
import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:hive/hive.dart';

part 'user_entitie.g.dart';

@HiveType(typeId: 1)
class SellerEntitiy extends HiveObject {
  @HiveField(0)
  final int? id;
  @HiveField(1)
  final String? image;
  @HiveField(2)
  final String? bgImage;
  @HiveField(3)
  final String? nationalIdImage;
  @HiveField(4)
  final String? firebaseId;
  @HiveField(5)
  final String? email;
  @HiveField(6)
  final String? name;
  @HiveField(7)
  final String? address;
  @HiveField(8)
  final String? whatsappNumber;
  @HiveField(9)
  final String? phoneNumber;
  @HiveField(10)
  final String? governorate;
  @HiveField(11)
  final String? createAt;
  @HiveField(12)
  final bool? isVerified;
  @HiveField(13)
  final int? soldItems;
  @HiveField(14)
  final List<ReviewEntitie>? reviews;
  @HiveField(15)
  final List<ProductEntite>? products;
  @HiveField(16)
  final List<ProductEntite>? saved_products;
  @HiveField(17)
  final String? bio;

  SellerEntitiy({
    required this.id,
    required this.image,
    required this.bgImage,
    required this.nationalIdImage,
    required this.firebaseId,
    required this.email,
    required this.name,
    required this.address,
    required this.whatsappNumber,
    required this.phoneNumber,
    required this.governorate,
    required this.createAt,
    required this.isVerified,
    required this.soldItems,
    this.reviews,
    this.products,
    this.saved_products,
    this.bio,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'bgImage': bgImage,
      'nationalIdImage': nationalIdImage,
      'firebaseId': firebaseId,
      'email': email,
      'name': name,
      'address': address,
      'whatsappNumber': whatsappNumber,
      'phoneNumber': phoneNumber,
      'governorate': governorate,
      'createAt': createAt,
      'isVerified': isVerified,
      'soldItems': soldItems,
      'reviews': reviews,
      'products': products?.map((e) => e.toJson()).toList(),
      'saved_products': saved_products?.map((e) => e.toJson()).toList(),
      'bio': bio,
    };
  }

  factory SellerEntitiy.fromJson(Map<String, dynamic> json) {
    return SellerEntitiy(
      id: json['id'] as int?,
      image: json['image'] as String?,
      bgImage: json['bgImage'] as String?,
      nationalIdImage: json['nationalIdImage'] as String?,
      firebaseId: json['firebaseId'] as String?,
      email: json['email'] as String?,
      name: json['name'] as String?,
      address: json['address'] as String?,
      whatsappNumber: json['whatsappNumber'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      governorate: json['governorate'] as String?,
      createAt: json['createAt'] as String?,
      isVerified: json['isVerified'] as bool?,
      soldItems: json['soldItems'] as int?,
      // reviews: json['reviews'] as List<ReviewEntitie>?,
      reviews: null,
      products: json['products'] != null
          ? (json['products'] as List)
                .map((e) => ProductEntite.fromJson(e as Map<String, dynamic>))
                .toList()
          : null,
      saved_products: json['saved_products'] != null
          ? (json['saved_products'] as List)
                .map((e) => ProductEntite.fromJson(e as Map<String, dynamic>))
                .toList()
          : null,
      bio: json['bio'] as String?,
    );
  }
}
