import 'attributes.dart';

class Datum {
  int? id;
  Attributes? attributes;

  Datum({this.id, this.attributes});

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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
