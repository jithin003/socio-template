import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

class FoodHome extends StatelessWidget {
  const FoodHome({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Hungry?',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildCategoryChip(context, 'Pizza', Icons.local_pizza),
              _buildCategoryChip(context, 'Burger', Icons.lunch_dining),
              _buildCategoryChip(context, 'Asian', Icons.ramen_dining),
              _buildCategoryChip(context, 'Drinks', Icons.local_drink),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('Nearby Restaurants', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        // Mock items directly here for speed
        _buildRestaurantCard(
          context,
          'Pizza Hut',
          'Italian • 20-30 min',
          'https://picsum.photos/seed/pizza/500/300',
          4.2,
        ),
        _buildRestaurantCard(
          context,
          'Burger King',
          'American • 15-25 min',
          'https://picsum.photos/seed/burger/500/300',
          4.5,
        ),
        _buildRestaurantCard(
          context,
          'Sushi Palace',
          'Japanese • 30-45 min',
          'https://picsum.photos/seed/sushi/500/300',
          4.8,
        ),
      ],
    );
  }

  Widget _buildCategoryChip(BuildContext context, String label, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Theme.of(context).primaryColor.withValues(alpha: 0.1),
            child: Icon(icon, color: Theme.of(context).primaryColor),
          ),
          const SizedBox(height: 5),
          Text(label),
        ],
      ),
    );
  }

  Widget _buildRestaurantCard(BuildContext context, String name, String subtitle, String imageUrl, double rating) {
    return GestureDetector(
      onTap: () => context.push('/food-detail', extra: {
        'name': name,
        'subtitle': subtitle,
        'imageUrl': imageUrl,
        'rating': rating,
      }),
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: 2,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'food_img_$name',
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(color: Colors.grey[200], height: 180),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(subtitle, style: TextStyle(color: Colors.grey[600])),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      rating.toString(),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
