import 'package:hive_flutter/hive_flutter.dart';

part 'review_entitie.g.dart';

@HiveType(typeId: 3)
class ReviewEntitie extends HiveObject {
  @HiveField(0)
  final int? id;
  @HiveField(1)
  final String? auther_name;
  @HiveField(2)
  final String? content;
  @HiveField(3)
  final DateTime? date;

  ReviewEntitie({
    required this.id,
    required this.auther_name,
    required this.content,
    required this.date,
  });
}
