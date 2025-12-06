import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class FoodDetailPage extends StatelessWidget {
  // Passing simplified data for now
  final String imageUrl;
  final String name;
  final String subtitle;
  final double rating;

  const FoodDetailPage({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.subtitle,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'food_img_$name',
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          rating.toString(),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 16)),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 20),
                  const Text('Menu', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  leading: Container(
                    width: 60, height: 60,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: NetworkImage('https://picsum.photos/seed/menu$index/100'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  title: Text('Menu Item ${index + 1}'),
                  subtitle: Text('Delicious food item description placeholder.'),
                  trailing: Text('\$${(index + 5) * 2}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  onTap: () {}, // Add to cart logic
                );
              },
              childCount: 10, // Mock menu items
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          boxShadow: [
             BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -5))
          ],
        ),
        child: FilledButton(
          onPressed: () {},
          child: const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text('View Cart', style: TextStyle(fontSize: 18)),
          ),
        ),
      ),
    );
  }
}
