import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/user/domain/entities/user.dart';
import 'package:task/features/user/presentation/providers/usecases_providers.dart';

final userManagementProvider = AsyncNotifierProvider<UserManagementNotifier, void>(() => UserManagementNotifier(),);

class UserManagementNotifier extends AsyncNotifier{
  @override
  FutureOr build() {
    return null;
  }

  Future<void> addUser(UserEntity user) async{
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final useCase = ref.read(addUserUseCaseProvider);
      await useCase.execute(user);
    });
  }

  Future<void> deleteUser(String idUser) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async{
      final useCase = ref.read(deleteUserUsecaseProvider);
      await useCase.execute(idUser);
    });
  }
}