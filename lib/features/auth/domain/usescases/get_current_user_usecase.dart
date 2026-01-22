import 'package:task/features/auth/domain/entities/auth_entity.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

class GetCurrentUserUsecase {
  AuthRepository repository;

  GetCurrentUserUsecase(this.repository);
  Future<AuthEntity?> execute() async {
    return repository.getCurrentUser();
  }
}
