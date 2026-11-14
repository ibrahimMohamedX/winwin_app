import 'attributes.dart';

class Data {
  int? id;
  Attributes? attributes;

  Data({this.id, this.attributes});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json['id'] as int?,
    attributes: json['attributes'] == null
        ? null
        : Attributes.fromJson(json['attributes'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'attributes': attributes?.toJson(),
  };
}
