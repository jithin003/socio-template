import 'package:flutter/material.dart';

class FoodSearchPage extends StatefulWidget {
  const FoodSearchPage({super.key});

  @override
  State<FoodSearchPage> createState() => _FoodSearchPageState();
}

class _FoodSearchPageState extends State<FoodSearchPage> {
  final TextEditingController _searchController = TextEditingController();

  final List<String> _categories = ['Pizza', 'Burger', 'Sushi', 'Vegan', 'Dessert', 'Drinks'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search for food or restaurants',
            border: InputBorder.none,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _categories.map((category) => ActionChip(
                label: Text(category),
                onPressed: () {
                  _searchController.text = category;
                },
              )).toList(),
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.restaurant),
                  title: Text('Restaurant Result $index'),
                  subtitle: const Text('Italian • 4.5 Stars • 20-30 min'),
                  onTap: () {
                    // Navigate to details (mock)
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
