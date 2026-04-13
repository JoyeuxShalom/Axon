import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/shared/specialist_model.dart';
import '../widgets/shared/helpers.dart';

class NeurologySpecialistsScreen extends StatefulWidget {
  const NeurologySpecialistsScreen({super.key});

  static const routeName = '/neurology-specialists';

  @override
  State<NeurologySpecialistsScreen> createState() => _NeurologySpecialistsScreenState();
}

class _NeurologySpecialistsScreenState extends State<NeurologySpecialistsScreen> {
  String _activeCategory = 'Neurologists';


  @override
  Widget build(BuildContext context) {
    final bool isNeuro = _activeCategory == 'Neurologists';
    final specialists = isNeuro ? neuroSpecialists : cardioSpecialists;

    return Scaffold(
      backgroundColor: AxonColors.pageBg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(isNeuro ? 'Neurology Specialists' : 'Cardiologists',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
        children: [
          if (isNeuro) ...[
            TextField(
              decoration: axonFieldDecoration(
                hint: 'Search by name or sub-specialty',
                prefix: const Icon(Icons.search_rounded,
                    color: AxonColors.mutedGrey),
              ),
            ),
            const SizedBox(height: 16),
          ],
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _filterChip(context, 'All Specialists', true),
                const SizedBox(width: 8),
                _filterChip(context, isNeuro ? 'Stroke Specialist' : 'Preventive', false),
                const SizedBox(width: 8),
                _filterChip(context, isNeuro ? 'Rehabilitation' : 'Heart Failure', false),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...specialists.map((doc) => _specialistCard(doc)).toList(),
        ],
      ),
    );
  }

  Widget _filterChip(BuildContext context, String label, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: active ? AxonColors.primaryRed : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: active ? AxonColors.primaryRed : AxonColors.borderLight),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: active ? Colors.white : AxonColors.heading,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _specialistCard(Specialist specialist) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AxonColors.borderLight),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade100,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: axonImageFallback(
                    title: specialist.name,
                    subtitle: specialist.specialty,
                    icon: Icons.person,
                    colors: [const Color(0xFFF8FAFC), const Color(0xFFEDF2F7)],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(specialist.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.w800, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(specialist.specialty,
                        style: const TextStyle(
                            color: AxonColors.primaryRed,
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            color: Colors.orange, size: 16),
                        const SizedBox(width: 4),
                        Text(specialist.rating,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 12)),
                        const SizedBox(width: 4),
                        Text('(${specialist.reviews} reviews)',
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, color: AxonColors.borderLight),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(specialist.experience,
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey)),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AxonColors.primaryRed,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(100, 36),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Book Now',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

const List<Specialist> neuroSpecialists = [
  Specialist(
    name: 'Dr. Sarah Jenkins',
    specialty: 'Stroke Specialist',
    rating: '4.9',
    reviews: '120',
    experience: '12 yrs exp',
    imagePath: 'file:///C:/Users/user/.gemini/antigravity/brain/70a53a64-233f-44fc-a774-03e71487976e/doctor_sarah_jenkins_neuro_1776000351854.png',
    description: 'Specializes in hypertension management and stroke prevention.',
  ),
  Specialist(
    name: 'Dr. Michael Chen',
    specialty: 'Neurorehabilitation',
    rating: '4.8',
    reviews: '85',
    experience: '8 yrs exp',
    imagePath: 'file:///C:/Users/user/.gemini/antigravity/brain/70a53a64-233f-44fc-a774-03e71487976e/doctor_michael_chen_neuro_1776000412844.png',
    description: 'Leading researcher in cardiovascular health and recovery.',
  ),
  Specialist(
    name: 'Dr. Elena Rodriguez',
    specialty: 'Vascular Neurology',
    rating: '5.0',
    reviews: '210',
    experience: '15 yrs exp',
    imagePath: 'file:///C:/Users/user/.gemini/antigravity/brain/70a53a64-233f-44fc-a774-03e71487976e/doctor_elena_rodriguez_neuro_1776000447525.png',
    description: 'Expert in cardiac electrophysiology and rhythm disorders.',
  ),
  Specialist(
    name: 'Dr. James Wilson',
    specialty: 'Stroke Specialist',
    rating: '4.7',
    reviews: '84',
    experience: '10 yrs exp',
    imagePath: 'file:///C:/Users/user/.gemini/antigravity/brain/70a53a64-233f-44fc-a774-03e71487976e/doctor_james_wilson_neuro_1776000501907.png',
    description: 'Specialist in cognitive neurology and stroke recovery.',
  ),
];

const List<Specialist> cardioSpecialists = [
  Specialist(
    name: 'Dr. Sarah Jenkins',
    specialty: 'Preventive Cardiology',
    rating: '4.9',
    reviews: '120',
    experience: '12 yrs exp',
    imagePath: 'file:///C:/Users/user/.gemini/antigravity/brain/70a53a64-233f-44fc-a774-03e71487976e/doctor_sarah_jenkins_neuro_1776000351854.png',
    description: 'Specializes in hypertension management and stroke prevention.',
  ),
  Specialist(
    name: 'Dr. Michael Chen',
    specialty: 'Heart Failure Specialist',
    rating: '4.8',
    reviews: '85',
    experience: '15 yrs exp',
    imagePath: 'file:///C:/Users/user/.gemini/antigravity/brain/70a53a64-233f-44fc-a774-03e71487976e/doctor_michael_chen_neuro_1776000412844.png',
    description: 'Leading researcher in cardiovascular health and recovery.',
  ),
  Specialist(
    name: 'Dr. Elena Rodriguez',
    specialty: 'Arrhythmia Expert',
    rating: '5.0',
    reviews: '42',
    experience: '8 yrs exp',
    imagePath: 'file:///C:/Users/user/.gemini/antigravity/brain/70a53a64-233f-44fc-a774-03e71487976e/doctor_elena_rodriguez_neuro_1776000447525.png',
    description: 'Expert in cardiac electrophysiology and rhythm disorders.',
  ),
];
