import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/post_model.dart';
import '../../core/services/dummy_service.dart';
import 'widgets/post_card.dart';

class SocialHome extends StatefulWidget {
  const SocialHome({super.key});

  @override
  State<SocialHome> createState() => _SocialHomeState();
}

class _SocialHomeState extends State<SocialHome> {
  late Future<List<PostModel>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _postsFuture = context.read<DummyService>().getPosts();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          _postsFuture = context.read<DummyService>().getPosts();
        });
      },
      child: FutureBuilder<List<PostModel>>(
        future: _postsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final posts = snapshot.data ?? [];
          return ListView.separated(
            itemCount: posts.length + 1,
            separatorBuilder: (context, index) => const SizedBox(height: 0),
            itemBuilder: (context, index) {
              if (index == 0) {
                 return _buildStoriesSection(context);
              }
              final post = posts[index - 1];
              return PostCard(post: post);
            },
          );
        },
      ),
    );
  }

  Widget _buildStoriesSection(BuildContext context) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(
           bottom: BorderSide(
             color: Theme.of(context).brightness == Brightness.dark 
                 ? Colors.grey[900]! 
                 : Colors.grey[200]!,
             width: 0.5,
           ),
        ),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        itemCount: 10,
        itemBuilder: (context, i) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(2.5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFDE0046), Color(0xFFF7A34B)],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=$i'),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  i == 0 ? 'Your Story' : 'User $i', 
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w400)
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

