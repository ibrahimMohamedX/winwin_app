
import 'attributes.dart';

class Datum {
  final int? id;
  final Attributes? attributes;

  const Datum({this.id, this.attributes});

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

  Datum copyWith({int? id, Attributes? attributes}) {
    return Datum(id: id ?? this.id, attributes: attributes ?? this.attributes);
  }
}
