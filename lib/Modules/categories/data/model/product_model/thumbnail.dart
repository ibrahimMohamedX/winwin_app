import 'provider_metadata.dart';

class Thumbnail {
  String? ext;
  String? url;
  String? hash;
  String? mime;
  String? name;
  dynamic path;
  double? size;
  double? width;
  double? height;
  double? sizeInBytes;
  ProviderMetadata? providerMetadata;

  Thumbnail({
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
}
