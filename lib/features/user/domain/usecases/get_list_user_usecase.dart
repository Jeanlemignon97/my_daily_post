import 'package:task/features/user/domain/entities/user.dart';
import 'package:task/features/user/domain/repository/user_repository.dart';

class GetListUserUsecase {
  UserRepository userRepository;

  GetListUserUsecase(this.userRepository);

  Stream<List<UserEntity>> execute() {
    return userRepository.getListUser();
  }
}
