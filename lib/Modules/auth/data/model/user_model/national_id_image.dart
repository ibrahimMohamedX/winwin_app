import 'package:WinWin/Modules/auth/data/model/user_model/datum.dart';

class NationalIdImage {
  final List<Datum>? data;

  const NationalIdImage({this.data});

  factory NationalIdImage.fromJson(Map<String, dynamic> json) =>
      NationalIdImage(
        data: (json['data'] as List<dynamic>?)
            ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'data': data?.map((e) => e.toJson()).toList(),
  };

  NationalIdImage copyWith({List<Datum>? data}) {
    return NationalIdImage(data: data ?? this.data);
  }
}
