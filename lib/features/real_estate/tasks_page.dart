import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/crm_models.dart';
import '../../core/services/dummy_service.dart';

class TasksPage extends StatelessWidget {
  const TasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks & Activities')),
      floatingActionButton: FloatingActionButton(onPressed: () {}, child: const Icon(Icons.add)),
      body: FutureBuilder<List<TaskModel>>(
        future: context.read<DummyService>().getTasks(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          final tasks = snapshot.data ?? [];
          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return CheckboxListTile(
                value: task.isCompleted,
                title: Text(task.title, style: TextStyle(decoration: task.isCompleted ? TextDecoration.lineThrough : null)),
                subtitle: Text('${task.type} • Due: ${task.dueDate.toString().split(' ')[0]}'),
                secondary: Icon(_getIconForType(task.type)),
                onChanged: (val) {},
              );
            },
          );
        },
      ),
    );
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'Call': return Icons.phone;
      case 'Email': return Icons.email;
      case 'Meeting': return Icons.people;
      default: return Icons.task;
    }
  }
}
