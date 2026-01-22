import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task/features/task/data/models/task_model.dart';
import 'package:task/features/task/domain/entities/task.dart';
import 'package:task/features/task/domain/repositories/task_repository.dart';

class FirebaseTaskRepository implements TaskRepository {
  final FirebaseFirestore firebaseFirestore;

  FirebaseTaskRepository(this.firebaseFirestore);

  //CollectionReference get _collection => firestore.coll
  final _collection = FirebaseFirestore.instance.collection('task');
  @override
  Future<void> addTask(Task task) async {
    // TODO: implement addTask
    final map = TaskModel(
            id: task.id,
            title: task.title,
            description: task.description,
            isDone: task.isDone)
        .toMap();
    await _collection.doc(task.id).set(map);
  }

  @override
  Future<void> deleteTask(String id) async {
    // TODO: implement deleteTask
    await _collection.doc(id).delete();
  }

  @override
  Stream<List<Task>> getTasks() {
    // TODO: implement getTasks
    return _collection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return TaskModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  @override
  Future<void> updateTask(Task task) async {
    // TODO: implement updateTask
    final map = TaskModel(
            id: task.id,
            title: task.title,
            description: task.description,
            isDone: task.isDone)
        .toMap();

    await _collection.doc(task.id).update(map);
  }
}
