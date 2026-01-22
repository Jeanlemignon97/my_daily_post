import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/home/data/repositories/post_repository_impl.dart';
import 'package:task/features/home/domain/repositories/post_repository.dart';

final postRepositoryProvider =
    Provider<PostRepository>((ref) => PostRepositoryImpl());
