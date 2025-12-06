import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/crm_models.dart';
import '../../core/services/dummy_service.dart';

class LeadsPage extends StatefulWidget {
  const LeadsPage({super.key});

  @override
  State<LeadsPage> createState() => _LeadsPageState();
}

class _LeadsPageState extends State<LeadsPage> {
  late Future<List<LeadModel>> _leadsFuture;

  @override
  void initState() {
    super.initState();
    _leadsFuture = context.read<DummyService>().getLeads();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leads'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.add))],
      ),
      body: FutureBuilder<List<LeadModel>>(
        future: _leadsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          final leads = snapshot.data ?? [];
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: leads.length,
            separatorBuilder: (c, i) => const Divider(),
            itemBuilder: (context, index) {
              final lead = leads[index];
              return ListTile(
                leading: CircleAvatar(child: Text(lead.name[0])),
                title: Text(lead.name),
                subtitle: Text('${lead.status} • Budget: \$${lead.budget/1000}k'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: const Icon(Icons.phone, color: Colors.green), onPressed: () {}),
                    IconButton(icon: const Icon(Icons.email, color: Colors.blue), onPressed: () {}),
                  ],
                ),
                onTap: () {},
              );
            },
          );
        },
      ),
    );
  }
}
