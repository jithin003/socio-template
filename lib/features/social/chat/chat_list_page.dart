import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.camera_alt_outlined)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.edit_note)),
        ],
      ),
      body: ListView.builder(
        itemCount: 15,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=chat$index'),
            ),
            title: Text('Friend $index', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
              index % 2 == 0 ? 'Hey, how are you?' : 'Sent a photo.', 
              maxLines: 1, 
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontWeight: index < 3 ? FontWeight.bold : FontWeight.normal),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('12:30 PM', style: TextStyle(color: Colors.grey, fontSize: 12)),
                if (index < 3)
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
                    child: Text('2', style: const TextStyle(color: Colors.white, fontSize: 10)),
                  ),
              ],
            ),
            onTap: () => context.push('/chat-detail', extra: 'Friend $index'),
          );
        },
      ),
    );
  }
}
