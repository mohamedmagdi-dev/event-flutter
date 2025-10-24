import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_c16/database/UsersDao.dart';
import 'package:evently_c16/database/model/AppUser.dart';
import 'package:evently_c16/database/model/event.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AppAuthProvider extends ChangeNotifier {

  User? _fbAuthUser = FirebaseAuth.instance.currentUser;
  AppUser? _databaseUser;
  final _fb_authService = FirebaseAuth.instance;
  AppAuthProvider() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) async {
      _fbAuthUser = user;
      if (user != null) {
        _databaseUser = await UsersDao.getUserById(user.uid);
      } else {
        _databaseUser = null;
      }
      notifyListeners();
    });

    retrieveUserFromDatabase();
  }

  bool isFavorite(Event event) {
    return _databaseUser?.favorites.contains(event.id) ?? false;
  }

  AppUser? getUser() {
    return _databaseUser;
  }

  void updateFavorites(List<String> favorites) {
    _databaseUser?.favorites = favorites;
  }

  void logout() async {
    await _fb_authService.signOut();
    _databaseUser = null;
    _fbAuthUser = null;
    notifyListeners();
  }

  Future<void> retrieveUserFromDatabase() async {
    if (_fbAuthUser != null) {
      _databaseUser = await UsersDao.getUserById(_fbAuthUser!.uid);
      notifyListeners();
    }
  }

  bool isLoggedInBefore() {
    return _fbAuthUser != null;
  }

  Future<AuthResponse> register(
      String email, String password, String name, String phone) async {
    try {
      final credential = await _fb_authService.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      AppUser user = AppUser(
        id: credential.user?.uid,
        name: name,
        phone: phone,
        email: email,
      );

      await UsersDao.addUser(user);
      _databaseUser = user;
      _fbAuthUser = credential.user;
      return AuthResponse(success: true, credential: credential);
    } on FirebaseAuthException catch (e) {
      if (e.code == AuthFailure.weakPassword.code) {
        return AuthResponse(success: false, failure: AuthFailure.weakPassword);
      } else if (e.code == AuthFailure.emailAlreadyUsed.code) {
        return AuthResponse(success: false, failure: AuthFailure.emailAlreadyUsed);
      }
    } catch (_) {}
    return AuthResponse(success: false, failure: AuthFailure.general);
  }

  Future<AuthResponse> login(String email, String password) async {
    try {
      final credential = await _fb_authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      AppUser? user = await UsersDao.getUserById(credential.user?.uid);
      _databaseUser = user;
      _fbAuthUser = credential.user;

      return AuthResponse(
        success: true,
        credential: credential,
        user: user,
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == AuthFailure.invalidCredentials.code) {
        return AuthResponse(
            success: false, failure: AuthFailure.invalidCredentials);
      }
    } catch (_) {}
    return AuthResponse(success: false, failure: AuthFailure.general);
  }
}

class AuthResponse {
  bool success;
  AuthFailure? failure;
  UserCredential? credential;
  AppUser? user;
  AuthResponse({
    required this.success,
    this.failure,
    this.credential,
    this.user,
  });
}

enum AuthFailure {
  weakPassword('weak-password'),
  emailAlreadyUsed('email-already-in-use'),
  invalidCredentials('invalid-credential'),
  general('Something went wrong');

  final String code;
  const AuthFailure(this.code);
}
