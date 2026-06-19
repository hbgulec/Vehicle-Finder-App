import 'package:hive/hive.dart';


@HiveType(typeId: 0)
class ParkingSpot extends HiveObject {
  @HiveField(0)
  final double latitude;

  @HiveField(1)
  final double longitude;

  @HiveField(2)
  final String note;

  @HiveField(3)
  final DateTime timestamp;

  ParkingSpot({
    required this.latitude,
    required this.longitude,
    required this.note,
    required this.timestamp,
  });

  ParkingSpot copyWith({
    double? latitude,
    double? longitude,
    String? note,
    DateTime? timestamp,
  }) {
    return ParkingSpot(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      note: note ?? this.note,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
