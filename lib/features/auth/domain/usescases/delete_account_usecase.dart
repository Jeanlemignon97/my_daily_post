import 'package:task/features/auth/domain/repository/auth_repository.dart';

class DeleteAccountUsecase {
  AuthRepository repository;

  DeleteAccountUsecase(this.repository);
  Future<void> execute() async {
    await repository.deleteAccount();
  }
}
