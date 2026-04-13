import 'package:flutter/material.dart';
import '../axon_theme.dart';

class HospitalTrackerScreen extends StatelessWidget {
  const HospitalTrackerScreen({super.key});

  static const routeName = '/hospital-tracker';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Nearby Stroke Centers',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              color: const Color(0xFFAAD3DF),
              child: Stack(
                children: [
                  const Center(
                    child: Icon(Icons.location_on_rounded,
                        color: AxonColors.primaryRed, size: 48),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: FloatingActionButton(
                      mini: true,
                      onPressed: () {},
                      backgroundColor: Colors.white,
                      child: const Icon(Icons.my_location, color: Colors.blue),
                    ),
                  )
                ],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text('3 Centers Found',
                    style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        color: AxonColors.heading)),
                const SizedBox(height: 16),
                _hospitalTile(
                  'Mount Sinai Hospital',
                  '0.8 miles away',
                  '24/7 Stroke Unit • JCI Accredited',
                  '5 mins drive',
                  Colors.green,
                ),
                const SizedBox(height: 12),
                _hospitalTile(
                  'NYC Health + Hospitals',
                  '1.2 miles away',
                  'Universal Care • Public Service',
                  '8 mins drive',
                  Colors.blue,
                ),
                const SizedBox(height: 12),
                _hospitalTile(
                  'Lenox Hill Hospital',
                  '2.4 miles away',
                  'Specialized Neurology Dept.',
                  '15 mins drive',
                  Colors.orange,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _hospitalTile(String name, String distance, String desc, String time, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AxonColors.borderLight),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.local_hospital_rounded, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w800, fontSize: 15)),
                const SizedBox(height: 4),
                Text('$distance • $time',
                    style: TextStyle(
                        color: color, fontSize: 12, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(desc,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.directions_rounded, color: Colors.blue),
        ],
      ),
    );
  }
}
