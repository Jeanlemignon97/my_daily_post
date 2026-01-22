
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/task/domain/entities/task.dart';
import 'package:task/features/task/providers/task_providers.dart';

class TaskDetailScreen extends ConsumerStatefulWidget {
  final Task task;
  const TaskDetailScreen({super.key, required this.task});

  @override
  ConsumerState<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends ConsumerState<TaskDetailScreen> {

  late TextEditingController _titleController;
  late TextEditingController _descController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descController = TextEditingController(text: widget.task.description);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Tache'),),
      body: Padding(padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(controller: _titleController, decoration: InputDecoration(labelText: "Titre"),),
          TextField(controller: _descController,decoration: InputDecoration(labelText: "Description"),),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: _saveChanges, child: Text("Enregistrer les modifications")),
          SizedBox(height: 10,),
          ElevatedButton.icon(onPressed: _deleteTask, label: Text("Supprimer"), icon: Icon(Icons.delete, color: Colors.white,), )
        ],
      ),),
    );
  }

  void _saveChanges(){
  final updated = widget.task.copyWith(title: _titleController.text.trim(),
  description: _descController.text.trim());
  ref.read(updateTaskUseCaseProvider).call(updated);
}

void _deleteTask(){
  ref.read(deleteTaskUseCaseProvder).call(widget.task.id);
  Navigator.pop(context);
}
}

