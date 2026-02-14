// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sebha_preset.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SebhaPresetAdapter extends TypeAdapter<SebhaPreset> {
  @override
  final int typeId = 0;

  @override
  SebhaPreset read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SebhaPreset(
      nameAr: fields[0] as String,
      nameEn: fields[1] as String,
      targetCount: fields[2] as int,
      totalCount: fields[3] as int,
      currentCount: fields[4] as int,
    );
  }

  @override
  void write(BinaryWriter writer, SebhaPreset obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.nameAr)
      ..writeByte(1)
      ..write(obj.nameEn)
      ..writeByte(2)
      ..write(obj.targetCount)
      ..writeByte(3)
      ..write(obj.totalCount)
      ..writeByte(4)
      ..write(obj.currentCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SebhaPresetAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
