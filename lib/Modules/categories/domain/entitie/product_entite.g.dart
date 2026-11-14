// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_entite.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductEntiteAdapter extends TypeAdapter<ProductEntite> {
  @override
  final int typeId = 0;

  @override
  ProductEntite read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProductEntite(
      id: fields[0] as int,
      images: (fields[1] as List).cast<String>(),
      title: fields[2] as String,
      description: fields[3] as String?,
      price: fields[4] as double,
      category: fields[5] as String,
      date: fields[6] as String?,
      condition: fields[7] as String,
      isSold: fields[8] as bool,
      features: (fields[9] as List?)?.cast<ProductFeatureEntitie>(),
      auther: fields[10] as SellerEntitiy?,
      isfav: fields[11] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, ProductEntite obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.images)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.price)
      ..writeByte(5)
      ..write(obj.category)
      ..writeByte(6)
      ..write(obj.date)
      ..writeByte(7)
      ..write(obj.condition)
      ..writeByte(8)
      ..write(obj.isSold)
      ..writeByte(9)
      ..write(obj.features)
      ..writeByte(10)
      ..write(obj.auther)
      ..writeByte(11)
      ..write(obj.isfav);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductEntiteAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
