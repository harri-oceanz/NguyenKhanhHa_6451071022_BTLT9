import '../services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {
  final AuthService _service = AuthService();

  Future<User?> login(String email, String password) {
    return _service.login(email, password);
  }

  Future<User?> register(String email, String password) {
    return _service.register(email, password);
  }

  Future<void> logout() {
    return _service.logout();
  }

  User? get currentUser => _service.currentUser;
}