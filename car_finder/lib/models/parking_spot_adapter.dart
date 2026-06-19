import 'package:hive/hive.dart';
import 'parking_spot.dart';

class ParkingSpotAdapter extends TypeAdapter<ParkingSpot> {
  @override
  final int typeId = 0;

  @override
  ParkingSpot read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ParkingSpot(
      latitude: fields[0] as double,
      longitude: fields[1] as double,
      note: fields[2] as String,
      timestamp: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ParkingSpot obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.latitude)
      ..writeByte(1)
      ..write(obj.longitude)
      ..writeByte(2)
      ..write(obj.note)
      ..writeByte(3)
      ..write(obj.timestamp);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ParkingSpotAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
