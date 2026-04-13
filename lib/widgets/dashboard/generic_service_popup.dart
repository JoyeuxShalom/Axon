import 'package:flutter/material.dart';
import '../../axon_theme.dart';

class GenericServicePopup extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final List<String> items;
  const GenericServicePopup(
      {super.key, required this.title, required this.icon, required this.color, required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 24),
          CircleAvatar(
              radius: 30,
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, color: color, size: 30)),
          const SizedBox(height: 16),
          Text(title,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AxonColors.heading)),
          const SizedBox(height: 24),
          ...items
              .map((item) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AxonColors.borderLight)),
                    child: Row(children: [
                      Icon(Icons.check_circle_rounded, color: color, size: 18),
                      const SizedBox(width: 12),
                      Text(item,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AxonColors.heading)),
                    ]),
                  ))
              .toList(),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                backgroundColor: AxonColors.heading,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16))),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
