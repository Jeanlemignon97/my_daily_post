import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/home/domain/usecases/create_post_usecase.dart';
import 'package:task/features/home/domain/usecases/delete_post_usecase.dart';
import 'package:task/features/home/domain/usecases/load_all_post_usecase.dart';
import 'package:task/features/home/presentation/providers/repository_provider.dart';

final createPostProvider = Provider<CreatePostUsecase>(
    (ref) => CreatePostUsecase(ref.watch(postRepositoryProvider)));

final deletePostProvider = Provider<DeletePostUsecase>(
    (ref) => DeletePostUsecase(ref.watch(postRepositoryProvider)));

final loadAllPostProvider = Provider<LoadAllPostUsecase>(
    (ref) => LoadAllPostUsecase(ref.watch(postRepositoryProvider)));
