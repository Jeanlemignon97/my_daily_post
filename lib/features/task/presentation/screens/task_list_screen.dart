import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riverpod/riverpod.dart';
import 'package:task/features/task/domain/entities/task.dart';
import 'package:task/features/task/domain/usecases/get_tasks_usecase.dart';
import 'package:task/features/task/presentation/screens/task_detail_screen.dart';
import 'package:task/features/task/providers/task_providers.dart';

class TaskListScreen extends ConsumerWidget {
  TaskListScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final getTasksUsecase = ref.watch(getTaskUseCaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Mes Taches',
          style: GoogleFonts.montserrat(),
        ),
      ),
      body: StreamBuilder<List<Task>>(
        stream: getTasksUsecase.call(),
        builder: (context, snaptshop) {
          final tasks = snaptshop.data ?? [];

          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return ListTile(
                title: Text(task.title),
                subtitle: Text(task.description),
                onTap: () => TaskDetailScreen(task: task),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTaskForm(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }
}

void _showTaskForm(BuildContext context, WidgetRef ref) {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text('Nouvelle tâche'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
          ),
          TextField(
            controller: descController,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () {
            final newTask = Task(
                id: '',
                title: titleController.text.trim(),
                description: descController.text.trim(),
                isDone: false);
            ref.read(addTaskUsesCaseProvider).call(newTask);
            Navigator.pop(context);
          },
          child: const Text('Ajouter'),
        )
      ],
    ),
  );
}
