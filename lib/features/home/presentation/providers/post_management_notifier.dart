import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/home/domain/entities/post.dart';
import 'package:task/features/home/presentation/providers/usecases_providers.dart';

final postManagementProvider =
    AsyncNotifierProvider<PostManagementNotifier, void>(
  () => PostManagementNotifier(),
);

class PostManagementNotifier extends AsyncNotifier {
  @override
  FutureOr build() {
    return null;
  }

  Future<void> createPost(Post post) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final useCase = ref.read(createPostProvider);
      await useCase.execute(post);
    });
  }

  Future<void> deletePost(String id) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final useCase = ref.read(deletePostProvider);
      await useCase.execute(id);
    });
  }
}
