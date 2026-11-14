import 'package:WinWin/Modules/auth/data/model/user_model/datum.dart';

class Cover {
  final List<Datum>? data;

  const Cover({this.data});

  factory Cover.fromJson(Map<String, dynamic> json) => Cover(
    data: (json['data'] as List<dynamic>?)
        ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'data': data?.map((e) => e.toJson()).toList(),
  };

  Cover copyWith({List<Datum>? data}) {
    return Cover(data: data ?? this.data);
  }
}
