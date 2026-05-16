/// Specialist data model.
class Specialist {
  final String name;
  final String specialty;
  final String rating;
  final String reviews;
  final String experience;
  final String imagePath;
  final String description;

  const Specialist({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.reviews,
    required this.experience,
    required this.imagePath,
    required this.description,
  });

  factory Specialist.fromJson(Map<String, dynamic> json) {
    return Specialist(
      name: json['name'] ?? 'Unknown Doctor',
      specialty: json['specialty'] ?? 'Specialist',
      rating: (json['rating'] ?? 0.0).toString(),
      reviews: (json['reviews'] ?? 0).toString(),
      experience: json['experience'] ?? 'N/A',
      imagePath: json['imagePath'] ?? '',
      description: json['description'] ?? '',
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
