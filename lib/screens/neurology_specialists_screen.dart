import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../axon_theme.dart';
import '../widgets/shared/specialist_model.dart';
import '../widgets/shared/helpers.dart';
import '../services/api_service.dart';

class NeurologySpecialistsScreen extends StatefulWidget {
  const NeurologySpecialistsScreen({super.key});

  static const routeName = '/neurology-specialists';

  @override
  State<NeurologySpecialistsScreen> createState() => _NeurologySpecialistsScreenState();
}

class _NeurologySpecialistsScreenState extends State<NeurologySpecialistsScreen> {
  String _activeCategory = 'Neurologists';
  List<Specialist> _specialists = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchSpecialists();
  }

  Future<void> _fetchSpecialists() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final category = _activeCategory == 'Neurologists' ? 'neurologist' : 'cardiologist';
      
      final response = await api.getSpecialists(category: category);
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        setState(() {
          _specialists = data.map((json) => Specialist.fromJson(json)).toList();
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to load specialists. Check connection.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isNeuro = _activeCategory == 'Neurologists';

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
          IconButton(onPressed: _fetchSpecialists, icon: const Icon(Icons.refresh_rounded)),
        ],
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator(color: AxonColors.primaryRed))
        : _errorMessage.isNotEmpty
          ? Center(child: Text(_errorMessage))
          : RefreshIndicator(
              onRefresh: _fetchSpecialists,
              child: ListView(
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
                        _filterChip('Neurologists'),
                        const SizedBox(width: 8),
                        _filterChip('Cardiologists'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (_specialists.isEmpty)
                    const Center(child: Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: Text('No specialists found.'),
                    ))
                  else
                    ..._specialists.map((doc) => _specialistCard(doc)).toList(),
                ],
              ),
            ),
    );
  }

  Widget _filterChip(String label) {
    final bool active = _activeCategory == label;
    return GestureDetector(
      onTap: () {
        setState(() => _activeCategory = label);
        _fetchSpecialists();
      },
      child: Container(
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
                width: 60, height: 60,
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
                    Text(specialist.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(specialist.specialty, style: const TextStyle(color: AxonColors.primaryRed, fontSize: 12, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: Colors.orange, size: 16),
                        const SizedBox(width: 4),
                        Text(specialist.rating, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                        const SizedBox(width: 4),
                        Text('(${specialist.reviews} reviews)', style: const TextStyle(color: Colors.grey, fontSize: 11)),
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
              Text(specialist.experience, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey)),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AxonColors.primaryRed,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(100, 36),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Book Now', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
