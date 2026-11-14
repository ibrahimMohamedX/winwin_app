import 'package:WinWin/Modules/auth/data/model/user_model/datum.dart';

class Reviews {
  final List<Datum>? data;

  const Reviews({this.data});

  factory Reviews.fromJson(Map<String, dynamic> json) => Reviews(
    data: (json['data'] as List<dynamic>?)
        ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'data': data?.map((e) => e.toJson()).toList(),
  };

  Reviews copyWith({List<Datum>? data}) {
    return Reviews(data: data ?? this.data);
  }
}
