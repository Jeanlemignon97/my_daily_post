import 'package:task/features/auth/domain/entities/auth_entity.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

class LoginWitEmailUsecase {
  AuthRepository repository;

  LoginWitEmailUsecase(this.repository);

  Future<AuthEntity?> execute(String email, String password){
    return repository.loginWithEmailPassword(email, password);
  }
}

