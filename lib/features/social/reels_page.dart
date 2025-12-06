import 'package:flutter/material.dart';

class ReelsPage extends StatefulWidget {
  const ReelsPage({super.key});

  @override
  State<ReelsPage> createState() => _ReelsPageState();
}

class _ReelsPageState extends State<ReelsPage> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: 10,
        itemBuilder: (context, index) {
          return Stack(
            fit: StackFit.expand,
            children: [
              // Placeholder for Video Player
              Container(
                color: Colors.primaries[index % Colors.primaries.length].shade800,
                child: Center(
                  child: Icon(Icons.play_circle_outline, size: 80, color: Colors.white.withValues(alpha: 0.5)),
                ),
              ),
              // Overlay UI
              Positioned(
                bottom: 20,
                left: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                           radius: 16,
                           backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=reels'), 
                        ),
                        const SizedBox(width: 10),
                        Text('User $index', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text('Amazing view! #travel #nature', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              Positioned(
                bottom: 20,
                right: 10,
                child: Column(
                  children: [
                    const Icon(Icons.favorite, color: Colors.white, size: 30),
                    const Text('1.2k', style: TextStyle(color: Colors.white)),
                    const SizedBox(height: 20),
                    const Icon(Icons.comment, color: Colors.white, size: 30),
                    const Text('345', style: TextStyle(color: Colors.white)),
                    const SizedBox(height: 20),
                    const Icon(Icons.share, color: Colors.white, size: 30),
                    const Text('Share', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
