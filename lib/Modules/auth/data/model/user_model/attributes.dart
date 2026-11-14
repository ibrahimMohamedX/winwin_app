import 'package:WinWin/Modules/auth/data/model/user_model/formats.dart';

import 'avatar.dart';
import 'cover.dart';
import 'national_id_image.dart';
import 'products.dart';
import 'reviews.dart';

class Attributes {
  final String? fullName;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? publishedAt;
  final String? governorate;
  final String? address;
  final String? whatsappNumber;
  final String? bio;
  final String? firebaseUid;
  final String? email;
  final String? phoneNumber;
  final bool? isVerified;
  final dynamic lastActiveAt;
  final dynamic verificationStatus;
  final dynamic averageRating;
  final dynamic reviewsCount;
  final dynamic soldItems;
  final Products? products;
  final Avatar? avatar;
  final Cover? cover;
  final NationalIdImage? nationalIdImage;
  final Reviews? reviews;
  final String? review_auther;
  final num? review_rating;
  final String? review_content;
  final DateTime? review_date;
  final UserFormats? formats;
  const Attributes({
    this.fullName,
    this.createdAt,
    this.updatedAt,
    this.publishedAt,
    this.governorate,
    this.address,
    this.whatsappNumber,
    this.bio,
    this.firebaseUid,
    this.email,
    this.phoneNumber,
    this.isVerified,
    this.lastActiveAt,
    this.verificationStatus,
    this.averageRating,
    this.reviewsCount,
    this.soldItems,
    this.products,
    this.avatar,
    this.cover,
    this.nationalIdImage,
    this.reviews,
    this.formats,
    this.review_auther,
    this.review_rating,
    this.review_content,
    this.review_date,
  });

  factory Attributes.fromJson(Map<String, dynamic> json) => Attributes(
    formats: json['formats'] == null
        ? null
        : UserFormats.fromJson(json['formats'] as Map<String, dynamic>),
    fullName: json['fullName'] as String?,
    createdAt: json['createdAt'] == null
        ? null
        : DateTime.parse(json['createdAt'] as String),
    updatedAt: json['updatedAt'] == null
        ? null
        : DateTime.parse(json['updatedAt'] as String),
    publishedAt: json['publishedAt'] == null
        ? null
        : DateTime.parse(json['publishedAt'] as String),
    governorate: json['governorate'] as String?,
    address: json['address'] as String?,
    whatsappNumber: json['whatsappNumber'] as String?,
    bio: json['bio'] as String?,
    firebaseUid: json['firebaseUID'] as String?,
    email: json['email'] as String?,
    phoneNumber: json['phoneNumber'] as String?,
    isVerified: json['isVerified'] as bool?,
    lastActiveAt: json['lastActiveAt'] as dynamic,
    verificationStatus: json['verificationStatus'] as dynamic,
    averageRating: json['averageRating'] as dynamic,
    reviewsCount: json['reviewsCount'] as dynamic,
    soldItems: json['soldItems'] as dynamic,
    products: json['products'] == null
        ? null
        : Products.fromJson(json['products'] as Map<String, dynamic>),
    avatar: json['avatar'] == null
        ? null
        : Avatar.fromJson(json['avatar'] as Map<String, dynamic>),
    cover: json['cover'] == null
        ? null
        : Cover.fromJson(json['cover'] as Map<String, dynamic>),
    nationalIdImage: json['nationalIdImage'] == null
        ? null
        : NationalIdImage.fromJson(
            json['nationalIdImage'] as Map<String, dynamic>,
          ),
    reviews: json['reviews'] == null
        ? null
        : Reviews.fromJson(json['reviews'] as Map<String, dynamic>),
    review_auther: json['reviewerName'] as String?,
    review_rating: (json['rating'] as num?)?.toDouble(),
    review_content: json['content'] as String?,
    review_date: json['date'] == null
        ? null
        : DateTime.parse(json['createdAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'fullName': fullName,
    'createdAt': createdAt?.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
    'publishedAt': publishedAt?.toIso8601String(),
    'governorate': governorate,
    'address': address,
    'whatsappNumber': whatsappNumber,
    'bio': bio,
    'firebaseUID': firebaseUid,
    'email': email,
    'phoneNumber': phoneNumber,
    'isVerified': isVerified,
    'lastActiveAt': lastActiveAt,
    'verificationStatus': verificationStatus,
    'averageRating': averageRating,
    'reviewsCount': reviewsCount,
    'soldItems': soldItems,
    'products': products?.toJson(),
    'avatar': avatar?.toJson(),
    'cover': cover?.toJson(),
    'nationalIdImage': nationalIdImage?.toJson(),
    'reviews': reviews?.toJson(),
  };

  Attributes copyWith({
    String? fullName,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? publishedAt,
    String? governorate,
    String? address,
    String? whatsappNumber,
    String? bio,
    String? firebaseUid,
    String? email,
    String? phoneNumber,
    bool? isVerified,
    dynamic lastActiveAt,
    dynamic verificationStatus,
    dynamic averageRating,
    dynamic reviewsCount,
    dynamic soldItems,
    Products? products,
    Avatar? avatar,
    Cover? cover,
    NationalIdImage? nationalIdImage,
    Reviews? reviews,
  }) {
    return Attributes(
      fullName: fullName ?? this.fullName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      publishedAt: publishedAt ?? this.publishedAt,
      governorate: governorate ?? this.governorate,
      address: address ?? this.address,
      whatsappNumber: whatsappNumber ?? this.whatsappNumber,
      bio: bio ?? this.bio,
      firebaseUid: firebaseUid ?? this.firebaseUid,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isVerified: isVerified ?? this.isVerified,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      averageRating: averageRating ?? this.averageRating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      soldItems: soldItems ?? this.soldItems,
      products: products ?? this.products,
      avatar: avatar ?? this.avatar,
      cover: cover ?? this.cover,
      nationalIdImage: nationalIdImage ?? this.nationalIdImage,
      reviews: reviews ?? this.reviews,
    );
  }
}
