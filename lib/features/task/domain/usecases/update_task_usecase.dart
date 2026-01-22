import 'package:task/features/task/domain/entities/task.dart';
import 'package:task/features/task/domain/repositories/task_repository.dart';

class UpdateTaskUsecase {

  final TaskRepository repository;

  UpdateTaskUsecase(this.repository);

  Future<void> call (Task task){
    return repository.updateTask(task);
  }
}