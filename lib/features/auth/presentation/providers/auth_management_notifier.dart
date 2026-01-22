import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/auth/domain/entities/auth_entity.dart';
import 'package:task/features/auth/presentation/providers/usecases_provider.dart';

final authManagementProvider =
    AsyncNotifierProvider<AuthManagementNotifier, AuthEntity?>(
  () => AuthManagementNotifier(),
);

class AuthManagementNotifier extends AsyncNotifier<AuthEntity?> {
  @override
  FutureOr<AuthEntity?> build() async {
    //await Future.delayed(const Duration(milliseconds: 100));
    // Au démarrage, on demande au repository : "Y a-t-il quelqu'un de connecté ?"
    return await ref.read(getCurrentUserProvider).execute();
  }

  Future<void> deleteAccount() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final useCase = ref.read(deleteAccountProvider);
      await useCase.execute();
      return null;
    });
    
  }

  Future<void> logOut() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final useCase = ref.read(logOutProvider);
      await useCase.execute();
    });
  }

  Future<AuthEntity?> registerWithEmailPassword(
      String name, String email, String password) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final useCase = ref.read(registerWithEmailProvider);
      return await useCase.execute(name, email, password);
    });

    return state.value;
  }

  Future<AuthEntity?> loginWithEmailPassword(
      String email, String password) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final useCase = ref.read(loginWitEmailProvider);
      return await useCase.execute(email, password);
    });

    return state.value;
  }

  // Apple Sign in
  Future<AuthEntity?> signInWithApple() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final useCase = ref.read(signInWithAppleProvider);
      return await useCase.execute();
    });
    return state.value;
  }
  
  // google sign in
   Future<AuthEntity?> signInWithGoogle() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final useCase = ref.read(signInWithGoogleProvider);
      return await useCase.execute();
    });
    return state.value;
  }
}
