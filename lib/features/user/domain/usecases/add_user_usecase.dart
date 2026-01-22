import 'package:task/features/user/domain/entities/user.dart';
import 'package:task/features/user/domain/repository/user_repository.dart';

class AddUserUsecase {
  final UserRepository userRepository;

  AddUserUsecase(this.userRepository);

  Future<void> execute(UserEntity newUser) async {
    // Ici on pourrait ajouter de la logique métier (ex: vérifier l'âge)
    if (newUser.age < 0) throw Exception("L'âge ne peut pas être négatif");
    return userRepository.addUser(newUser);
  }
}
