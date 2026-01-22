import 'package:task/features/auth/domain/entities/auth_entity.dart';

class AuthModel extends AuthEntity {
  AuthModel({required super.uid, required super.email});

  factory AuthModel.fromMap(Map<String, dynamic> map) {
    return AuthModel(uid: map['uid'], email: map['email']);
  }

  Map<String, dynamic> toJson() {
    return {'uid': uid, 'email': email};
  }
}
