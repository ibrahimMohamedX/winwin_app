import 'package:WinWin/Modules/categories/data/model/product_model/formats.dart';

import 'images.dart';
import 'seller.dart';
import 'specification.dart';

class Attributes {
  String? title;
  num? price;
  String? description;
  String? category;
  String? condition;
  List<Specification>? specifications;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? publishedAt;
  bool? isSold;
  Images? images;
  Seller? seller;
  Formats? formate;

  Attributes({
    this.title,
    this.price,
    this.description,
    this.category,
    this.condition,
    this.specifications,
    this.createdAt,
    this.updatedAt,
    this.publishedAt,
    this.isSold,
    this.images,
    this.seller,
    this.formate,
  });

  factory Attributes.fromJson(Map<String, dynamic> json) => Attributes(
    formate: json['formats'] == null
        ? null
        : Formats.fromJson(json['formats'] as Map<String, dynamic>),
    title: json['title'] as String?,
    price: (json['price'] as num?)?.toDouble(),
    description: json['description'] as String?,
    category: json['category'] as String?,
    condition: json['condition'] as String?,
    specifications: (json['specifications'] as List<dynamic>?)
        ?.map((e) => Specification.fromJson(e as Map<String, dynamic>))
        .toList(),
    createdAt: json['createdAt'] == null
        ? null
        : DateTime.parse(json['createdAt'] as String),
    updatedAt: json['updatedAt'] == null
        ? null
        : DateTime.parse(json['updatedAt'] as String),
    publishedAt: json['publishedAt'] == null
        ? null
        : DateTime.parse(json['publishedAt'] as String),
    isSold: json['isSold'] as bool?,
    images: json['images'] == null
        ? null
        : Images.fromJson(json['images'] as Map<String, dynamic>),
    seller: json['seller'] == null
        ? null
        : Seller.fromJson(json['seller'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'title': title,
    'price': price,
    'description': description,
    'category': category,
    'condition': condition,
    'specifications': specifications?.map((e) => e.toJson()).toList(),
    'createdAt': createdAt?.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
    'publishedAt': publishedAt?.toIso8601String(),
    'isSold': isSold,
    'images': images?.toJson(),
    'seller': seller?.toJson(),
  };
}
