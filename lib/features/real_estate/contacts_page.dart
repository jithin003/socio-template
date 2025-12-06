import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/crm_models.dart';
import '../../core/services/dummy_service.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: FutureBuilder<List<ContactModel>>(
        future: context.read<DummyService>().getContacts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          final contacts = snapshot.data ?? [];
          return ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              final contact = contacts[index];
              return ListTile(
                leading: CircleAvatar(backgroundColor: Colors.teal[100], child: Text(contact.name[0], style: const TextStyle(color: Colors.teal))),
                title: Text(contact.name),
                subtitle: Text('${contact.role} • ${contact.company}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              );
            },
          );
        },
      ),
    );
  }
}
