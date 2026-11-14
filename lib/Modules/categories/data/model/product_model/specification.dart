class Specification {
  String? key;
  String? value;

  Specification({this.key, this.value});

  factory Specification.fromJson(Map<String, dynamic> json) => Specification(
    key: json['key'] as String?,
    value: json['value'] as String?,
  );

  Map<String, dynamic> toJson() => {'key': key, 'value': value};
}
