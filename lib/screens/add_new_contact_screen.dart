import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/shared/helpers.dart';

class AddNewContactScreen extends StatelessWidget {
  const AddNewContactScreen({super.key});

  static const routeName = '/add-contact';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('New Emergency Contact',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add someone who should be notified first in case of an emergency.',
              style: TextStyle(color: Colors.grey, height: 1.4),
            ),
            const SizedBox(height: 32),
            TextField(
              decoration: axonFieldDecoration(
                hint: 'Full Name',
                prefix: const Icon(Icons.person_outline_rounded),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: axonFieldDecoration(
                hint: 'Relationship',
                prefix: const Icon(Icons.people_outline_rounded),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: axonFieldDecoration(
                hint: 'Phone Number',
                prefix: const Icon(Icons.phone_outlined),
              ),
            ),
            const SizedBox(height: 32),
            const Text('Notification Priority',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AxonColors.fieldFill,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.priority_high_rounded, color: AxonColors.primaryRed),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('High Priority Indicator',
                            style: TextStyle(fontWeight: FontWeight.w800)),
                        Text('System will bypass silent mode on their device.',
                            style: TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  ),
                  Icon(Icons.check_circle_rounded, color: AxonColors.primaryRed),
                ],
              ),
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: axonPrimaryButtonStyle(),
              child: const Text('Add Contact'),
            ),
          ],
        ),
      ),
    );
  }
}
