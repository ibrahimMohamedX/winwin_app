// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_entitie.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SellerEntitiyAdapter extends TypeAdapter<SellerEntitiy> {
  @override
  final int typeId = 1;

  @override
  SellerEntitiy read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SellerEntitiy(
      id: fields[0] as int?,
      image: fields[1] as String?,
      bgImage: fields[2] as String?,
      nationalIdImage: fields[3] as String?,
      firebaseId: fields[4] as String?,
      email: fields[5] as String?,
      name: fields[6] as String?,
      address: fields[7] as String?,
      whatsappNumber: fields[8] as String?,
      phoneNumber: fields[9] as String?,
      governorate: fields[10] as String?,
      createAt: fields[11] as String?,
      isVerified: fields[12] as bool?,
      soldItems: fields[13] as int?,
      reviews: (fields[14] as List?)?.cast<ReviewEntitie>(),
      products: (fields[15] as List?)?.cast<ProductEntite>(),
      saved_products: (fields[16] as List?)?.cast<ProductEntite>(),
    );
  }

  @override
  void write(BinaryWriter writer, SellerEntitiy obj) {
    writer
      ..writeByte(17)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.image)
      ..writeByte(2)
      ..write(obj.bgImage)
      ..writeByte(3)
      ..write(obj.nationalIdImage)
      ..writeByte(4)
      ..write(obj.firebaseId)
      ..writeByte(5)
      ..write(obj.email)
      ..writeByte(6)
      ..write(obj.name)
      ..writeByte(7)
      ..write(obj.address)
      ..writeByte(8)
      ..write(obj.whatsappNumber)
      ..writeByte(9)
      ..write(obj.phoneNumber)
      ..writeByte(10)
      ..write(obj.governorate)
      ..writeByte(11)
      ..write(obj.createAt)
      ..writeByte(12)
      ..write(obj.isVerified)
      ..writeByte(13)
      ..write(obj.soldItems)
      ..writeByte(14)
      ..write(obj.reviews)
      ..writeByte(15)
      ..write(obj.products)
      ..writeByte(16)
      ..write(obj.saved_products);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SellerEntitiyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
