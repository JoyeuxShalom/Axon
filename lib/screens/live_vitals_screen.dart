import 'package:flutter/material.dart';
import '../axon_theme.dart';

class LiveVitalsScreen extends StatelessWidget {
  const LiveVitalsScreen({super.key});

  static const routeName = '/live-vitals';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AxonColors.pageBgAlt,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Live Vitals Monitor'),
        actions: const [
          Icon(Icons.settings_outlined),
          SizedBox(width: 16),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AxonColors.borderLight)),
            child: Row(
              children: [
                const Icon(Icons.watch_rounded, color: AxonColors.success),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Connection Active',
                          style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                              color: AxonColors.heading)),
                      Text('IoT Device ID: #8821-X',
                          style: TextStyle(
                              fontSize: 11, color: Colors.grey.shade500)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Last Synced',
                        style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey.shade400,
                            fontWeight: FontWeight.w700)),
                    const Text('Just now',
                        style: TextStyle(
                            fontSize: 11,
                            color: AxonColors.primaryRed,
                            fontWeight: FontWeight.w800)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AxonColors.borderLight)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.favorite_border_rounded,
                            size: 16, color: AxonColors.primaryRed),
                        SizedBox(width: 8),
                        Text('HEART RATE',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: Colors.grey,
                                letterSpacing: 0.5)),
                      ],
                    ),
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                            color: AxonColors.iconPinkBg,
                            borderRadius: BorderRadius.circular(4)),
                        child: const Text('LIVE',
                            style: TextStyle(
                                color: AxonColors.primaryRed,
                                fontSize: 10,
                                fontWeight: FontWeight.w800))),
                  ],
                ),
                const SizedBox(height: 12),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('72',
                        style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.w800,
                            color: AxonColors.heading,
                            height: 1)),
                    SizedBox(width: 4),
                    Text('BPM',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey,
                            height: 2)),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                    height: 80,
                    decoration: BoxDecoration(
                        color: AxonColors.iconPinkBg,
                        borderRadius: BorderRadius.circular(8))),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AxonColors.borderLight)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.bloodtype_outlined,
                        size: 16, color: AxonColors.primaryRed),
                    SizedBox(width: 8),
                    Text('BLOOD PRESSURE',
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: Colors.grey,
                            letterSpacing: 0.5)),
                  ],
                ),
                const SizedBox(height: 12),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('120/80',
                        style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            color: AxonColors.heading,
                            height: 1)),
                    SizedBox(width: 4),
                    Text('mmHg',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey,
                            height: 1.5)),
                  ],
                ),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Icon(Icons.check_circle_rounded,
                        size: 14, color: AxonColors.success),
                    SizedBox(width: 4),
                    Text('Normal Range',
                        style: TextStyle(
                            color: AxonColors.success,
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AxonColors.borderLight)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.air_rounded,
                        size: 16, color: AxonColors.primaryRed),
                    SizedBox(width: 8),
                    Text('OXYGEN SATURATION',
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: Colors.grey,
                            letterSpacing: 0.5)),
                  ],
                ),
                const SizedBox(height: 12),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('98',
                        style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            color: AxonColors.heading,
                            height: 1)),
                    SizedBox(width: 4),
                    Text('% SpO2',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey,
                            height: 1.5)),
                  ],
                ),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Icon(Icons.check_circle_rounded,
                        size: 14, color: AxonColors.success),
                    SizedBox(width: 4),
                    Text('Optimal',
                        style: TextStyle(
                            color: AxonColors.success,
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                    height: 8,
                    decoration: BoxDecoration(
                        color: AxonColors.fieldFill,
                        borderRadius: BorderRadius.circular(4)),
                    alignment: Alignment.centerRight,
                    child: FractionallySizedBox(
                        widthFactor: 0.98,
                        child: Container(
                            decoration: BoxDecoration(
                                color: AxonColors.primaryRed,
                                borderRadius: BorderRadius.circular(4))))),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: AxonColors.iconPinkBg,
                borderRadius: BorderRadius.circular(16)),
            child: const Row(
              children: [
                Icon(Icons.auto_graph_rounded,
                    color: AxonColors.primaryRed, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Daily Insights',
                          style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AxonColors.heading,
                              fontSize: 13)),
                      SizedBox(height: 4),
                      Text(
                          'Your resting heart rate is 5% lower than yesterday. Keep it up!',
                          style: TextStyle(
                              fontSize: 11, color: AxonColors.bodyGrey)),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
