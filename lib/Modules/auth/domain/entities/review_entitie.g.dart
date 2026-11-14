// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_entitie.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ReviewEntitieAdapter extends TypeAdapter<ReviewEntitie> {
  @override
  final int typeId = 3;

  @override
  ReviewEntitie read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ReviewEntitie(
      id: fields[0] as int?,
      auther_name: fields[1] as String?,
      content: fields[2] as String?,
      date: fields[3] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, ReviewEntitie obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.auther_name)
      ..writeByte(2)
      ..write(obj.content)
      ..writeByte(3)
      ..write(obj.date);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReviewEntitieAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
