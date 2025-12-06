import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/models/real_estate_model.dart';
import '../../core/services/dummy_service.dart';

class RealEstateHome extends StatefulWidget {
  const RealEstateHome({super.key});

  @override
  State<RealEstateHome> createState() => _RealEstateHomeState();
}

class _RealEstateHomeState extends State<RealEstateHome> {
  late Future<List<RealEstateModel>> _propertiesFuture;

  @override
  void initState() {
    super.initState();
    _propertiesFuture = context.read<DummyService>().getProperties();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<RealEstateModel>>(
      future: _propertiesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final properties = snapshot.data ?? [];
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: properties.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Discover', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const Text('Best homes for you', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _FilterChip(label: 'House', isSelected: true),
                        _FilterChip(label: 'Apartment'),
                        _FilterChip(label: 'Hotel'),
                        _FilterChip(label: 'Villa'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            }
            final property = properties[index - 1];
            return GestureDetector(
              onTap: () => context.push('/property-detail', extra: property),
              child: Card(
                margin: const EdgeInsets.only(bottom: 20),
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                elevation: 4,
                shadowColor: Colors.black12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Stack(
                       children: [
                         Hero(
                           tag: 'property_img_${property.id}',
                           child: CachedNetworkImage(
                             imageUrl: property.imageUrl,
                             height: 220,
                             width: double.infinity,
                             fit: BoxFit.cover,
                           ),
                         ),
                       Positioned(
                         top: 12,
                         right: 12,
                         child: CircleAvatar(
                           backgroundColor: Colors.white,
                           radius: 16,
                           child: Icon(Icons.favorite_border, size: 20, color: Colors.grey[800]),
                         ),
                       ),
                       Positioned(
                         bottom: 12,
                         left: 12,
                         child: Container(
                           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                           decoration: BoxDecoration(
                             color: Colors.blueAccent,
                             borderRadius: BorderRadius.circular(8),
                           ),
                           child: Text(
                             '\$${property.price.toStringAsFixed(0)}',
                             style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                           ),
                         ),
                       ),
                     ],
                   ),
                   Padding(
                     padding: const EdgeInsets.all(16),
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(property.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                         const SizedBox(height: 4),
                         Row(
                           children: [
                             Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                             const SizedBox(width: 4),
                             Text(property.location, style: TextStyle(color: Colors.grey[600])),
                           ],
                         ),
                         const SizedBox(height: 12),
                         Row(
                           children: [
                             _FeatureBadge(icon: Icons.bed, text: '${property.beds} Beds'),
                             const SizedBox(width: 16),
                             _FeatureBadge(icon: Icons.bathtub, text: '${property.baths} Baths'),
                             const SizedBox(width: 16),
                             _FeatureBadge(icon: Icons.square_foot, text: '${property.areaSqFt} sqft'),
                           ],
                         ),
                       ],
                     ),
                   ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  const _FilterChip({required this.label, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Theme.of(context).primaryColor : Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _FeatureBadge extends StatelessWidget {
  final IconData icon;
  final String text;
  const _FeatureBadge({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[500]),
        const SizedBox(width: 6),
        Text(text, style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w500)),
      ],
    );
  }
}
