import 'package:task/features/task/domain/entities/task.dart';

abstract class TaskRepository {
  /// Ecouter en temps réel toutes les taches
  Stream<List<Task>> getTasks();

  ///Ajouter une nouvelle Tache
  Future<void> addTask(Task task);

  /// Modifier une tache existante
  Future<void> updateTask(Task task);

  /// Supprimer une tache par son id
  Future<void> deleteTask(String id);
}