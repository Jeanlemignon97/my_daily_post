import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:task/features/auth/domain/usescases/delete_account_usecase.dart';
import 'package:task/features/auth/domain/usescases/get_current_user_usecase.dart';
import 'package:task/features/auth/domain/usescases/get_hello_message_use_case.dart';
import 'package:task/features/auth/domain/usescases/log_out_usecase.dart';
import 'package:task/features/auth/domain/usescases/login_wit_email_usecase.dart';
import 'package:task/features/auth/domain/usescases/register_with_email_usecase.dart';
import 'package:task/features/auth/domain/usescases/send_password_usecase.dart';
import 'package:task/features/auth/domain/usescases/sign_in_with_apple_usecase.dart';
import 'package:task/features/auth/domain/usescases/sign_in_with_google_usecase.dart';
import 'package:task/features/auth/presentation/providers/repository_provider.dart';

final deleteAccountProvider = Provider<DeleteAccountUsecase>(
    (ref) => DeleteAccountUsecase(ref.watch(authRepositoryProvider)));

final getCurrentUserProvider = Provider<GetCurrentUserUsecase>(
    (ref) => GetCurrentUserUsecase(ref.watch(authRepositoryProvider)));
// logout provider
final logOutProvider = Provider<LogOutUsecase>(
    (ref) => LogOutUsecase(ref.watch(authRepositoryProvider)));

// Login with email provider
final loginWitEmailProvider = Provider<LoginWitEmailUsecase>(
    (ref) => LoginWitEmailUsecase(ref.watch(authRepositoryProvider)));

final registerWithEmailProvider = Provider<RegisterWithEmailUsecase>(
    (ref) => RegisterWithEmailUsecase(ref.watch(authRepositoryProvider)));

final sendPasswordProvider = Provider<SendPasswordUsecase>(
    (ref) => SendPasswordUsecase(ref.watch(authRepositoryProvider)));

// Provider sign in Apple
final signInWithAppleProvider = Provider<SignInWithAppleUsecase>(
    (ref) => SignInWithAppleUsecase(ref.watch(authRepositoryProvider)));

// Provider sign in Google
final signInWithGoogleProvider = Provider<SignInWithGoogleUsecase>(
    (ref) => SignInWithGoogleUsecase(ref.watch(authRepositoryProvider)));

final helloMessageProvider = FutureProvider<String>((ref) async {
  final repository = ref.watch(authRepositoryProvider); // Ton provider de repo
  return GetHelloMessageUseCase(repository).execute();
});
