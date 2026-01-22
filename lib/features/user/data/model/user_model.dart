import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task/features/user/domain/entities/user.dart';

class UserModel extends UserEntity {
  UserModel(
      {required super.id,
      required super.nom,
      required super.prenom,
      required super.age,
      required super.sexe,
      required super.createdAt});

  // convertir firestore en un objet user
  factory UserModel.fromMap(Map<String, dynamic> map, String documentId) {
    return UserModel(
        id: documentId,
        nom: map['nom'] ?? '',
        prenom: map['prenom'] ?? '',
        age: map['age'] ?? 0,
        sexe: map['sexe'] ?? '',
        //// Conversion sécurisée du Timestamp Firebase vers DateTime
        createdAt: (map['createdAt'] as Timestamp).toDate(),); 
  }

  // convertir un objet user en map pour firestore
  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'prenom': prenom,
      'age': age,
      'sexe': sexe,
      'createdAt': createdAt,
    };
  }
}
