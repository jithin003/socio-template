import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RealEstateDashboard extends StatelessWidget {
  const RealEstateDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 200.0,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Agent Dashboard'),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.teal, Colors.tealAccent.shade400],
                  ),
                ),
                child: Center(
                   child: CustomPaint(
                     size: const Size(300, 100),
                     painter: SalesGraphPainter(),
                   ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   _buildStatRow(),
                   const SizedBox(height: 24),
                   const Text('Quick Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                   const SizedBox(height: 12),
                   _buildQuickActions(context),
                   const SizedBox(height: 24),
                    const Text('Latest News', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                   const SizedBox(height: 12),
                   _buildNewsCard('Market Update: Rates Drop', 'Interest rates have dropped to a historic low...'),
                   _buildNewsCard('New MLS Integration', 'We have successfully integrated with the local MLS...'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow() {
    return const Row(
      children: [
        Expanded(child: _StatCard(label: 'Total Sales', value: '\$2.4M', icon: Icons.attach_money, color: Colors.green)),
        SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Active Leads', value: '42', icon: Icons.people, color: Colors.orange)),
        SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Pending Tasks', value: '8', icon: Icons.task, color: Colors.blue)),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _ActionButton(label: 'Leads', icon: Icons.person_add, onTap: () => context.push('/leads')),
        _ActionButton(label: 'Tasks', icon: Icons.check_circle, onTap: () => context.push('/tasks')),
        _ActionButton(label: 'Contacts', icon: Icons.contacts, onTap: () => context.push('/contacts')),
        _ActionButton(label: 'Listings', icon: Icons.home_work, onTap: () => context.go('/listings')),
      ],
    );
  }

  Widget _buildNewsCard(String title, String summary) {
     return Card(
       margin: const EdgeInsets.only(bottom: 12),
       child: ListTile(
         leading: const Icon(Icons.newspaper, color: Colors.teal),
         title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
         subtitle: Text(summary),
       ),
     );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4)],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.teal.withValues(alpha: 0.1),
            child: Icon(icon, color: Colors.teal),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class SalesGraphPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path();
    path.moveTo(0, size.height * 0.8);
    path.quadraticBezierTo(size.width * 0.25, size.height * 0.5, size.width * 0.5, size.height * 0.6);
    path.quadraticBezierTo(size.width * 0.75, size.height * 0.9, size.width, size.height * 0.2);

    canvas.drawPath(path, paint);
    
    // Fill
    final fillPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;
      
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    
    canvas.drawPath(path, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
