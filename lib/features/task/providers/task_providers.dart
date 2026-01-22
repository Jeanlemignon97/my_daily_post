

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod/riverpod.dart';
import 'package:task/features/task/data/repositories/firebase_task_repository.dart';
import 'package:task/features/task/domain/repositories/task_repository.dart';
import 'package:task/features/task/domain/usecases/add_task_usecase.dart';
import 'package:task/features/task/domain/usecases/delete_task_usecase.dart';
import 'package:task/features/task/domain/usecases/get_tasks_usecase.dart';
import 'package:task/features/task/domain/usecases/update_task_usecase.dart';

/// Repository concret : FirebaseTaskRepository
final taskRepositoryProvider = Provider<TaskRepository>((ref) => FirebaseTaskRepository(FirebaseFirestore.instance),);

/// Add Task
final addTaskUsesCaseProvider = Provider<AddTaskUsecase>((ref) => AddTaskUsecase(ref.read(taskRepositoryProvider)),);

/// Update Task
final updateTaskUseCaseProvider = Provider<UpdateTaskUsecase>((ref) => UpdateTaskUsecase(ref.read(taskRepositoryProvider)),);

/// Delete Task
final deleteTaskUseCaseProvder = Provider<DeleteTaskUsecase>((ref) => DeleteTaskUsecase(ref.read(taskRepositoryProvider)),);

/// Get Task List
final getTaskUseCaseProvider = Provider<GetTasksUsecase>((ref) => GetTasksUsecase(ref.read(taskRepositoryProvider)),);


