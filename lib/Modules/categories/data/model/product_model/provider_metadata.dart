class ProviderMetadata {
  String? publicId;
  String? resourceType;

  ProviderMetadata({this.publicId, this.resourceType});

  factory ProviderMetadata.fromJson(Map<String, dynamic> json) {
    return ProviderMetadata(
      publicId: json['public_id'] as String?,
      resourceType: json['resource_type'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'public_id': publicId,
    'resource_type': resourceType,
  };
}
