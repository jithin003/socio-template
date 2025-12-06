import 'package:flutter/material.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          return Card(
             child: Padding(
               padding: const EdgeInsets.all(16.0),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Text('Order #12345$index', style: const TextStyle(fontWeight: FontWeight.bold)),
                       Text(index == 0 ? 'Processing' : 'Delivered', style: TextStyle(color: index == 0 ? Colors.orange : Colors.green)),
                     ],
                   ),
                   const SizedBox(height: 8),
                   const Text('3 Items • \$145.00'),
                   const SizedBox(height: 8),
                   const Text('Placed on Dec 07, 2025', style: TextStyle(color: Colors.grey)),
                   const SizedBox(height: 12),
                   OutlinedButton(
                     onPressed: () {},
                     child: const Text('View Details'),
                   ),
                 ],
               ),
             ),
          );
        },
      ),
    );
  }
}
