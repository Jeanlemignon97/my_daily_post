import 'package:task/features/user/domain/entities/user.dart';

abstract class UserRepository {
  Future<void> addUser(UserEntity newUser);
  Future<void> updateUser(UserEntity user);
  Future<void> deleteUser(String idUser);
  Stream<List<UserEntity>> getListUser();
}
