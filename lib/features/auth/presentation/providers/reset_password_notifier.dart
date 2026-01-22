// Un simple provider pour gérer l'état de l'envoi du mail uniquement
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/auth/presentation/providers/usecases_provider.dart';

final resetPasswordProvider = AutoDisposeAsyncNotifierProvider<ResetPasswordNotifier, String?>(
  () => ResetPasswordNotifier(),
);

class ResetPasswordNotifier extends AutoDisposeAsyncNotifier<String?> {
  @override
  FutureOr<String?> build() => null; // Au début, pas de message

  Future<void> sendResetEmail(String email) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await ref.read(sendPasswordProvider).execute(email);
    });
  }
}