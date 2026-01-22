import 'package:task/features/auth/domain/repository/auth_repository.dart';

class LogOutUsecase {
  AuthRepository repository;

  LogOutUsecase(this.repository);

  Future<void> execute() async{
    await repository.logOut();
  }
}