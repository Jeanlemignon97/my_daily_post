import 'package:flutter/material.dart';
import 'package:task/features/task/domain/entities/task.dart';
import 'package:task/features/task/domain/repositories/task_repository.dart';

class GetTasksUsecase {
  final TaskRepository repository;

  GetTasksUsecase(this.repository);

  Stream<List<Task>> call (){
    return repository.getTasks();
  }
}