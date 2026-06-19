import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../models/parking_spot.dart';

final parkingSpotsProvider = NotifierProvider<ParkingSpotsNotifier, List<ParkingSpot>>(() {
  return ParkingSpotsNotifier();
});

class ParkingSpotsNotifier extends Notifier<List<ParkingSpot>> {
  @override
  List<ParkingSpot> build() {
    _loadSpots();
    final box = Hive.box<ParkingSpot>('parkingSpots');
    return box.values.toList()..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  void _loadSpots() {
    final box = Hive.box<ParkingSpot>('parkingSpots');
    state = box.values.toList()..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  Future<void> addSpot(ParkingSpot spot) async {
    final box = Hive.box<ParkingSpot>('parkingSpots');
    await box.add(spot);
    state = [spot, ...state];
  }

  Future<void> removeSpot(ParkingSpot spot) async {
    await spot.delete();
    _loadSpots();
  }
}

final activeParkingSpotProvider = Provider<ParkingSpot?>((ref) {
  final spots = ref.watch(parkingSpotsProvider);
  return spots.isNotEmpty ? spots.first : null;
});
