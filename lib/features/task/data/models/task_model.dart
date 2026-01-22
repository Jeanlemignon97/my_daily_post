import 'package:equatable/equatable.dart';
import 'package:task/features/task/domain/entities/task.dart';

class TaskModel extends Task {
  final String id;
  final String title;
  final String description;
  final bool isDone;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    this.isDone = false,
  }) : super(id: id, title: title, description: description, isDone: isDone);

  factory TaskModel.fromMap(Map<String, dynamic> map, String id) {
    return TaskModel(
        id: id,
        title: map['title'] ,
        description: map['description'],
        isDone: map['isDone']);
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'isDone': isDone,
    };
  }
}
