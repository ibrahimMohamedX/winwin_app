// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_feature_entitie.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductFeatureEntitieAdapter extends TypeAdapter<ProductFeatureEntitie> {
  @override
  final int typeId = 2;

  @override
  ProductFeatureEntitie read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProductFeatureEntitie(
      key: fields[0] as String,
      value: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ProductFeatureEntitie obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.key)
      ..writeByte(1)
      ..write(obj.value);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductFeatureEntitieAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
