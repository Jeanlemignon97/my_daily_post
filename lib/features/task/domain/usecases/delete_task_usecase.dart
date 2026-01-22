import 'package:task/features/task/domain/repositories/task_repository.dart';

class DeleteTaskUsecase {
  final TaskRepository repository;

  DeleteTaskUsecase(this.repository);

  Future<void> call (String id){
    return repository.deleteTask(id);
  }
}