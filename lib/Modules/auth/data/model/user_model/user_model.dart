import 'package:WinWin/Modules/auth/domain/entities/review_entitie.dart';
import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/categories/data/model/product_model/product_model.dart';

import 'attributes.dart';

class SellerModel {
  final int? id;
  final Attributes? attributes;

  const SellerModel({this.id, this.attributes});

  factory SellerModel.fromJson(Map<String, dynamic> json) => SellerModel(
    id: json['id'] as int?,
    attributes: json['attributes'] == null
        ? null
        : Attributes.fromJson(json['attributes'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'attributes': attributes?.toJson(),
  };

  SellerModel copyWith({int? id, Attributes? attributes}) {
    return SellerModel(
      id: id ?? this.id,
      attributes: attributes ?? this.attributes,
    );
  }

  SellerEntitiy toEntity() {
    // log('=== toEntity() called ===');
    // log('Name: ${attributes?.fullName}');
    // log('firebaseid: ${attributes?.firebaseUid}');
    // log('avatar: ${attributes?.avatar}');
    // log('avatar.data: ${attributes?.avatar?.data}');
    // if (attributes?.avatar?.data != null &&
    //     attributes!.avatar!.data!.isNotEmpty) {
    //   log('avatar.data[0]: ${attributes?.avatar?.data?[0]}');
    //   log(
    //     'avatar.data[0].attributes: ${attributes?.avatar?.data?[0].attributes}',
    //   );
    //   log(
    //     'avatar.data[0].attributes.formats: ${attributes?.avatar?.data?[0].attributes?.formats}',
    //   );
    //   log(
    //     'avatar.data[0].attributes.formats.thumbnail: ${attributes?.avatar?.data?[0].attributes?.formats?.thumbnail}',
    //   );
    // log(
    //   'avatar.data[0].attributes.formats.thumbnail.url: ${attributes?.avatar?.data?[0].attributes?.formats?.thumbnail?.url}',
    // );
    // log(
    //   'products ===>>>>>>.: ${attributes?.products?.data?.map((e) {
    //     return ProductModel.fromJson(e.toJson()).toEntity();
    //   }).toList()}',
    // );
    //   //   // log('avatar.data[0].attributes.url: ${attributes?.avatar?.data?[0].attributes?.url}');
    // }
    // log('=== toEntity() finished ===');
    return SellerEntitiy(
      id: id,
      image:
          attributes?.avatar?.data?[0].attributes?.formats?.thumbnail?.url ??
          '',

      bgImage:
          attributes?.cover?.data?[0].attributes?.formats?.thumbnail?.url ?? '',
      nationalIdImage:
          attributes
              ?.nationalIdImage
              ?.data?[0]
              .attributes
              ?.formats
              ?.thumbnail
              ?.url ??
          '',
      firebaseId: attributes?.firebaseUid,
      email: attributes?.email,
      name: attributes?.fullName ?? '',
      bio: attributes?.bio ?? '',
      address: attributes?.address ?? '',
      whatsappNumber: attributes?.whatsappNumber ?? '',
      phoneNumber: attributes?.phoneNumber ?? '',
      governorate: attributes?.governorate ?? '',
      createAt: attributes?.createdAt?.toIso8601String() ?? '',
      isVerified: attributes?.isVerified ?? false,
      soldItems: attributes?.soldItems ?? 0,
      reviews:
          attributes?.reviews?.data
              ?.map(
                (e) => ReviewEntitie(
                  id: e.id,
                  auther_name: e.attributes?.review_auther ?? '',
                  content: e.attributes?.review_content ?? '',
                  date: e.attributes?.review_date,
                ),
              )
              .toList() ??
          [],
      // products:
      //     attributes?.products?.data
      //         ?.map((e) => ProductModel.fromJson(e.toJson()).toEntity())
      //         .toList() ??
      //     [],
      products:
          attributes?.products?.data!
              .map((e) => ProductModel.fromJson(e.toJson()).toEntity())
              .toList() ??
          [],
    );
  }

  // factory SellerModel.fromEntity(SellerEntitiy entity) {
  //   return SellerModel(
  //     id: entity.id,
  //     attributes: Attributes(
  //       fullName: entity.name,
  //       firebaseUid: entity.firebaseId,
  //       email: entity.email,
  //       bio: entity.bio,
  //       address: entity.address,
  //       whatsappNumber: entity.whatsappNumber,
  //       phoneNumber: entity.phoneNumber,
  //       governorate: entity.governorate,
  //       createdAt: entity.createAt != null
  //           ? DateTime.tryParse(entity.createAt!)
  //           : null,
  //       isVerified: entity.isVerified,
  //       soldItems: entity.soldItems,
  //       avatar: entity.image != null && entity.image!.isNotEmpty
  //           ? Avatar(
  //               data: [
  //                 Datum(
  //                   id: 0,
  //                   attributes: Attributes(
  //                     formats: UserFormats(
  //                       thumbnail: Thumbnail(url: entity.image),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             )
  //           : null,
  //       cover: entity.bgImage != null && entity.bgImage!.isNotEmpty
  //           ? Cover(
  //               data: [
  //                 Datum(
  //                   id: 0,
  //                   attributes: Attributes(
  //                     formats: UserFormats(
  //                       thumbnail: Thumbnail(url: entity.bgImage),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             )
  //           : null,
  //       nationalIdImage:
  //           entity.nationalIdImage != null && entity.nationalIdImage!.isNotEmpty
  //           ? NationalIdImage(
  //               data: [
  //                 Datum(
  //                   id: 0,
  //                   attributes: Attributes(
  //                     formats: UserFormats(
  //                       thumbnail: Thumbnail(url: entity.nationalIdImage),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             )
  //           : null,
  //       // products: entity.products != null && entity.products!.isNotEmpty
  //       //     ? Products(
  //       //         data: entity.products!
  //       //             .map((product) => ProductModel.fromEntity(product))
  //       //             .toList(),
  //       //       )
  //       //     : null,
  //       products: null,
  //       reviews: entity.reviews != null && entity.reviews!.isNotEmpty
  //           ? Reviews(
  //               data: entity.reviews!
  //                   .map(
  //                     (review) => Datum(
  //                       id: review.id,
  //                       attributes: Attributes(
  //                         review_auther: review.auther_name,
  //                         review_content: review.content,
  //                         review_date: review.date,
  //                       ),
  //                     ),
  //                   )
  //                   .toList(),
  //             )
  //           : null,
  //     ),
  //   );
  // }
  toojson(SellerEntitiy entity) {
    return {
      "data": {
        "fullName": entity.name,
        "governorate": entity.governorate,
        "address": entity.address,
        "whatsappNumber": entity.whatsappNumber,
        "firebaseUID": entity.firebaseId,
        "email": entity.email,
        "phoneNumber": entity.phoneNumber,
        "isVerified": entity.isVerified,
        "bio": entity.bio,
        // "verificationStatus": "Pending",
        // "averageRating": null,
        // "reviewsCount": null,
        // "soldItems": null,
        // "products": {
        //     "data": []
        // },
        "avatar": {
          "data": [
            {
              "attributes": {
                "formats": {
                  "thumbnail": {"url": entity.image, "provider": "cloudinary"},
                },
              },
            },
          ],
        },
        "cover": {
          "data": [
            {
              "attributes": {
                "formats": {
                  "thumbnail": {
                    "url": entity.bgImage,
                    "provider": "cloudinary",
                  },
                },
              },
            },
          ],
        },
        "nationalIdImage": {
          "data": [
            {
              "attributes": {
                "formats": {
                  "thumbnail": {
                    "url": entity.nationalIdImage,
                    "provider": "cloudinary",
                  },
                },
              },
            },
          ],
        },
      },
    };
  }
}
