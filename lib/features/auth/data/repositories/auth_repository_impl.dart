import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:task/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:task/features/auth/domain/entities/auth_entity.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<void> deleteAccount() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) throw Exception('No user Logged in');

      await user.delete();
    } catch (e) {
      throw Exception('Delete user failed $e');
    }
  }

  @override
  Future<AuthEntity?> getCurrentUser() async {
    final firebaseUser = _firebaseAuth.currentUser;

    if (firebaseUser == null) return null;

    return AuthEntity(uid: firebaseUser.uid, email: firebaseUser.email!);
  }

  @override
  Future<void> logOut() async {
    await _firebaseAuth.signOut();
  }

  @override
  Future<AuthEntity?> loginWithEmailPassword(
      String email, String password) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      AuthEntity user = AuthEntity(uid: userCredential.user!.uid, email: email);

      return user;
    } catch (e) {
      throw Exception('Login failed $e');
    }
  }

  @override
  Future<AuthEntity?> registerWithEmailPassword(
      String name, String email, String password) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);
      AuthEntity user = AuthEntity(uid: userCredential.user!.uid, email: email);

      return user;
    } catch (e) {
      throw Exception('Register failed __ $e');
    }
  }

  @override
  Future<String> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return 'Password reset email! Check your inbox';
    } catch (e) {
      return "An error occured : $e";
    }
  }

  @override
  Future<String> fetchHelloMessage() async {
    // TODO: implement fetchHelloMessage
    return await remoteDataSource.getHelloMessage();
  }

  @override
  Future<AuthEntity?> signInWithApple() async {
    // implement signInWithApple

    // request Apple Id credentials
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
          scopes: [
            AppleIDAuthorizationScopes.email,
            AppleIDAuthorizationScopes.fullName
          ]);

      // create an OAuth credential
      final oAuthCredential = OAuthProvider("apple.com").credential(
          idToken: appleCredential.identityToken,
          accessToken: appleCredential.authorizationCode);

      // sign in with the credential
      UserCredential userCredential =
          await _firebaseAuth.signInWithCredential(oAuthCredential);

      // firebase user
      final firebaseUser = userCredential.user;

      // user cancelled the sign-in process
      if (firebaseUser == null) return null;

      // create user entity
      AuthEntity authEntity =
          AuthEntity(uid: firebaseUser.uid, email: firebaseUser.email ?? '');
      return authEntity;
    } catch (e) {
      print("Error signing in with Apple $e");
      return null;
    }
  }

  @override
Future<AuthEntity?> signInWithGoogle() async {
  try {
    // 1. Accéder à l'instance unique (Singleton)
    final googleSignIn = GoogleSignIn.instance;

    // 2. Initialiser (obligatoire dans cette version avant tout appel)
    // Vous pouvez laisser les paramètres vides si tout est dans votre GoogleService-Info.plist
    await googleSignIn.initialize();

    // 3. Lancer l'authentification (la méthode s'appelle 'authenticate' ici)
    final GoogleSignInAccount gUser = await googleSignIn.authenticate();

    // 4. Obtenir les tokens
    final GoogleSignInAuthentication gAuth = gUser.authentication;

    // 5. Créer le credential pour Firebase
    final credential = GoogleAuthProvider.credential(
      idToken: gAuth.idToken,
    );

    // 6. Connecter à Firebase
    final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
    
    final user = userCredential.user;
    if (user != null) {
      return AuthEntity(
        uid: user.uid,
        email: user.email ?? '',
      );
    }
    return null;

  } catch (e) {
    print("Erreur d'authentification : $e");
    return null;
  }
}
}
