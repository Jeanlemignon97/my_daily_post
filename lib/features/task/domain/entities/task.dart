import 'package:equatable/equatable.dart';
import 'package:flutter/scheduler.dart';

class Task extends Equatable {
  final String id;
  final String title;
  final String description;
  final bool isDone;

  const Task({
    required this.id,
    required this.title,
    required this.description,
    this.isDone = false,
  });

  Task copyWith(
      {String? id, String? title, String? description, bool? isDone}) {
    return Task(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        isDone: isDone ?? this.isDone);
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, title, description, isDone];
}
