// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entry_filter_type.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class EntryFilterTypeAdapter extends TypeAdapter<EntryFilterType> {
  @override
  final int typeId = 1;

  @override
  EntryFilterType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return EntryFilterType.thisMonth;
      case 1:
        return EntryFilterType.last3Months;
      case 2:
        return EntryFilterType.yearToDate;
      case 3:
        return EntryFilterType.allTime;
      case 4:
        return EntryFilterType.byMonth;
      default:
        return EntryFilterType.thisMonth;
    }
  }

  @override
  void write(BinaryWriter writer, EntryFilterType obj) {
    switch (obj) {
      case EntryFilterType.thisMonth:
        writer.writeByte(0);
        break;
      case EntryFilterType.last3Months:
        writer.writeByte(1);
        break;
      case EntryFilterType.yearToDate:
        writer.writeByte(2);
        break;
      case EntryFilterType.allTime:
        writer.writeByte(3);
        break;
      case EntryFilterType.byMonth:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EntryFilterTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
