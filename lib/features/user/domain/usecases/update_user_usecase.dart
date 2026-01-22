import 'package:task/features/user/domain/entities/user.dart';
import 'package:task/features/user/domain/repository/user_repository.dart';

class UpdateUserUsecase {
  UserRepository repository;

  UpdateUserUsecase(this.repository);

  Future<void> execute(UserEntity user) async {
    return repository.updateUser(user);
  }
}
