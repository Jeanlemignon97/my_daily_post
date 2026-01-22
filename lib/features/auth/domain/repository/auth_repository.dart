import 'package:task/features/auth/domain/entities/auth_entity.dart';


abstract class AuthRepository {
  Future<AuthEntity?> loginWithEmailPassword(String email, String password);
  Future<AuthEntity?> registerWithEmailPassword(
      String name, String email, String password);
  Future<void> logOut();
  Future<AuthEntity?> getCurrentUser();
  Future<String> sendPasswordResetEmail(String email);
  Future<void> deleteAccount();
  Future<String> fetchHelloMessage();
  Future<AuthEntity?> signInWithGoogle();
  Future<AuthEntity?> signInWithApple();
}
