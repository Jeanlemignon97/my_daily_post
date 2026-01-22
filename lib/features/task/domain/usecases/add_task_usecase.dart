import 'package:task/features/task/domain/entities/task.dart';
import 'package:task/features/task/domain/repositories/task_repository.dart';

class AddTaskUsecase {
  final TaskRepository repository;

  AddTaskUsecase(this.repository);

  Future<void> call(Task task) {
    return repository.addTask(task);
  }
}