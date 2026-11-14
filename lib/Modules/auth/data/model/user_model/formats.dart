import 'thumbnail.dart';

class UserFormats {
  final Thumbnail? thumbnail;

  const UserFormats({this.thumbnail});

  factory UserFormats.fromJson(Map<String, dynamic> json) => UserFormats(
    thumbnail: json['thumbnail'] == null
        ? null
        : Thumbnail.fromJson(json['thumbnail'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {'thumbnail': thumbnail?.toJson()};

  UserFormats copyWith({Thumbnail? thumbnail}) {
    return UserFormats(thumbnail: thumbnail ?? this.thumbnail);
  }
}
