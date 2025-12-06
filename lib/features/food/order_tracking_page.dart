import 'package:flutter/material.dart';

class OrderTrackingPage extends StatelessWidget {
  const OrderTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Track Order')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Map Placeholder
            Container(
              height: 300,
              width: double.infinity,
              color: Colors.grey[300],
              child: Stack(
                children: [
                  const Center(child: Text('Map View Placeholder', style: TextStyle(color: Colors.grey, fontSize: 20))),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            const CircleAvatar(child: Icon(Icons.delivery_dining)),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Driver: Mike', style: TextStyle(fontWeight: FontWeight.bold)),
                                  Text('Arriving in 15 mins'),
                                ],
                              ),
                            ),
                            IconButton(onPressed: () {}, icon: const Icon(Icons.phone, color: Colors.green)),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Order Status', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  _buildTimelineItem(title: 'Order Placed', time: '10:30 AM', isCompleted: true, showLine: true),
                  _buildTimelineItem(title: 'Confirmed', time: '10:32 AM', isCompleted: true, showLine: true),
                  _buildTimelineItem(title: 'Preparing', time: '10:40 AM', isCompleted: true, showLine: true),
                  _buildTimelineItem(title: 'Out for Delivery', time: '11:00 AM', isCompleted: false, showLine: true),
                  _buildTimelineItem(title: 'Delivered', time: '--:--', isCompleted: false, showLine: false),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem({required String title, required String time, required bool isCompleted, required bool showLine}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isCompleted ? Colors.green : Colors.grey,
            ),
            if (showLine)
              Container(
                height: 40,
                width: 2,
                color: isCompleted ? Colors.green : Colors.grey[300],
              ),
          ],
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isCompleted ? Colors.black : Colors.grey)),
            Text(time, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 40),
          ],
        ),
      ],
    );
  }
}
