import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/parking_spot.dart';
import '../providers/parking_provider.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  Future<void> _navigateBackToCar(BuildContext context, ParkingSpot spot) async {
    final url = 'https://www.google.com/maps/dir/?api=1&destination=${spot.latitude},${spot.longitude}';
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open map application')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spots = ref.watch(parkingSpotsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Parking History'),
      ),
      body: spots.isEmpty
          ? const Center(
              child: Text('No parking history yet.'),
            )
          : ListView.builder(
              itemCount: spots.length,
              itemBuilder: (context, index) {
                final spot = spots[index];
                return Dismissible(
                  key: Key(spot.key.toString() + spot.timestamp.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    ref.read(parkingSpotsProvider.notifier).removeSpot(spot);
                  },
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.directions_car),
                    ),
                    title: Text(spot.note.isEmpty ? 'Unnamed Spot' : spot.note),
                    subtitle: Text(DateFormat('MMM d, yyyy - h:mm a').format(spot.timestamp)),
                    trailing: IconButton(
                      icon: const Icon(Icons.navigation, color: Colors.blue),
                      onPressed: () => _navigateBackToCar(context, spot),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
