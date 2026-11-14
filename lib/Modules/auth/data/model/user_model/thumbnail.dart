import 'provider_metadata.dart';

class Thumbnail {
  final String? ext;
  final String? url;
  final String? hash;
  final String? mime;
  final String? name;
  final dynamic path;
  final num? size;
  final num? width;
  final num? height;
  final num? sizeInBytes;
  final ProviderMetadata? providerMetadata;

  const Thumbnail({
    this.ext,
    this.url,
    this.hash,
    this.mime,
    this.name,
    this.path,
    this.size,
    this.width,
    this.height,
    this.sizeInBytes,
    this.providerMetadata,
  });

  factory Thumbnail.fromJson(Map<String, dynamic> json) => Thumbnail(
    ext: json['ext'] as String?,
    url: json['url'] as String?,
    hash: json['hash'] as String?,
    mime: json['mime'] as String?,
    name: json['name'] as String?,
    path: json['path'] as dynamic,
    size: (json['size'] as num?)?.toDouble(),
    width: (json['width'] as num?)?.toDouble(),
    height: (json['height'] as num?)?.toDouble(),
    sizeInBytes: (json['sizeInBytes'] as num?)?.toDouble(),
    providerMetadata: json['provider_metadata'] == null
        ? null
        : ProviderMetadata.fromJson(
            json['provider_metadata'] as Map<String, dynamic>,
          ),
  );

  Map<String, dynamic> toJson() => {
    'ext': ext,
    'url': url,
    'hash': hash,
    'mime': mime,
    'name': name,
    'path': path,
    'size': size,
    'width': width,
    'height': height,
    'sizeInBytes': sizeInBytes,
    'provider_metadata': providerMetadata?.toJson(),
  };

  Thumbnail copyWith({
    String? ext,
    String? url,
    String? hash,
    String? mime,
    String? name,
    dynamic path,
    double? size,
    double? width,
    double? height,
    double? sizeInBytes,
    ProviderMetadata? providerMetadata,
  }) {
    return Thumbnail(
      ext: ext ?? this.ext,
      url: url ?? this.url,
      hash: hash ?? this.hash,
      mime: mime ?? this.mime,
      name: name ?? this.name,
      path: path ?? this.path,
      size: size ?? this.size,
      width: width ?? this.width,
      height: height ?? this.height,
      sizeInBytes: sizeInBytes ?? this.sizeInBytes,
      providerMetadata: providerMetadata ?? this.providerMetadata,
    );
  }
}
