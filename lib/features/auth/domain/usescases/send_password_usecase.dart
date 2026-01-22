import 'package:task/features/auth/domain/repository/auth_repository.dart';

class SendPasswordUsecase {
  AuthRepository repository;

  SendPasswordUsecase(this.repository);

    Future<String> execute(String email) async{
      return repository.sendPasswordResetEmail(email);
    }
}