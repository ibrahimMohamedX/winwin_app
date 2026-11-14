import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/Modules/categories/domain/entitie/product_feature_entitie.dart';
import 'package:intl/intl.dart';
import 'attributes.dart';

class ProductModel {
  int? id;
  Attributes? attributes;

  ProductModel({this.id, this.attributes});

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] as int?,
    attributes: json['attributes'] == null
        ? null
        : Attributes.fromJson(json['attributes'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'attributes': attributes?.toJson(),
  };

  ProductEntite toEntity() {
    // log('product id : ${id}');
    // log('selller id : ${attributes?.seller?.data?.id}');
    // log('selller name : ${attributes?.seller?.data?.attributes?.fullName}');
    return ProductEntite(
      id: id ?? 0,
      images:
          attributes?.images?.data
              ?.map((i) => i.attributes?.formate?.thumbnail?.url ?? '')
              .toList() ??
          [],
      title: attributes?.title ?? '',
      description: attributes?.description ?? '',
      price: attributes?.price?.toDouble() ?? 0.0,
      category: attributes?.category ?? '',
      date: DateFormat(
        "dd/MM/yy",
      ).format(attributes?.createdAt ?? DateTime.now()),
      condition: attributes?.condition ?? '',
      isSold: attributes?.isSold ?? false,
      features: attributes?.specifications != null
          ? attributes?.specifications!
                    .map(
                      (e) => ProductFeatureEntitie(
                        key: e.key ?? '',
                        value: e.value ?? '',
                      ),
                    )
                    .toList() ??
                []
          : [],
      // auther: attributes?.seller?.data != null
      //     ? SellerModel(
      //         id: attributes!.seller!.data!.id,
      //         attributes: attributes!.seller!.data!.attributes,
      //       ).toEntity()
      //     : null,
      auther: attributes?.seller?.data?.toEntity(),
    );
  }
}
