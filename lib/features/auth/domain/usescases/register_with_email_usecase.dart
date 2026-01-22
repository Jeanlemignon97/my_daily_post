import 'package:task/features/auth/domain/entities/auth_entity.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

class RegisterWithEmailUsecase {
  AuthRepository repository;

  RegisterWithEmailUsecase(this.repository);

  Future<AuthEntity?> execute(
      String name, String email, String password) async {
    return repository.registerWithEmailPassword(name, email, password);
  }
}
