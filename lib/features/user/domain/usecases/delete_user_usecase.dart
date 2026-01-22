import 'package:task/features/user/domain/repository/user_repository.dart';

class DeleteUserUsecase {
  UserRepository userRepository;
  DeleteUserUsecase(this.userRepository);

  Future<void> execute(String idUser) async {
    return userRepository.deleteUser(idUser);
  }
}
