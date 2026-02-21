import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import 'package:get/get.dart';

class AuthRepository {
  final AuthService _authService = Get.find<AuthService>();

  Future<UserCredential> login(String email, String password) async {
    return await _authService.signIn(email, password);
  }

  Future<UserCredential> register(String email, String password) async {
    return await _authService.signUp(email, password);
  }

  Future<void> saveUserDetails(UserModel user) async {
    await _authService.saveUser(user);
  }

  Future<UserModel?> getUserDetails(String uid) async {
    return await _authService.getUser(uid);
  }

  Future<void> logout() async {
    await _authService.signOut();
  }
}
