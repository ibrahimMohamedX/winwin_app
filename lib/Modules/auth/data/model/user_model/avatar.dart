
import 'datum.dart';

class Avatar {
  final List<Datum>? data;

  const Avatar({this.data});

  factory Avatar.fromJson(Map<String, dynamic> json) => Avatar(
    data: (json['data'] as List<dynamic>?)
        ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'data': data?.map((e) => e.toJson()).toList(),
  };

  Avatar copyWith({List<Datum>? data}) {
    return Avatar(data: data ?? this.data);
  }
}
