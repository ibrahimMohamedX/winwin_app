import 'thumbnail.dart';

class Formats {
  Thumbnail? thumbnail;

  Formats({this.thumbnail});

  factory Formats.fromJson(Map<String, dynamic> json) => Formats(
    thumbnail: json['thumbnail'] == null
        ? null
        : Thumbnail.fromJson(json['thumbnail'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {'thumbnail': thumbnail?.toJson()};
}
