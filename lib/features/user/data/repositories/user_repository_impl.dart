import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task/features/user/data/model/user_model.dart';
import 'package:task/features/user/domain/entities/user.dart';
import 'package:task/features/user/domain/repository/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  @override
  Future<void> addUser(UserEntity newUser) async {
    final model = UserModel(
        id: newUser.id,
        nom: newUser.nom,
        prenom: newUser.prenom,
        age: newUser.age,
        sexe: newUser.sexe,
        createdAt: newUser.createdAt);

    await _firebaseFirestore.collection('users').add(model.toMap());
  }

  @override
  Future<void> deleteUser(String idUser) async {
    await _firebaseFirestore.collection('users').doc(idUser).delete();
  }

  @override
  Stream<List<UserEntity>> getListUser() {
    return _firebaseFirestore
        .collection('users')
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((toElement) => UserModel.fromMap(toElement.data(), toElement.id))
          .toList();
    });
  }

  @override
  Future<void> updateUser(UserEntity user) async {
    final model = UserModel(
        id: user.id,
        nom: user.nom,
        prenom: user.prenom,
        age: user.age,
        sexe: user.sexe,
        createdAt: user.createdAt);

    await _firebaseFirestore
        .collection('users')
        .doc(user.id)
        .update(model.toMap());
  }
}
