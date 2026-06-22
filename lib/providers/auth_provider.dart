import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../core/services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final authStateProvider = StreamProvider<User?>((ref) {
  return FirebaseAuth.instance.authStateChanges();
});

final authProvider = Provider<AuthProvider>((ref) {
  return AuthProvider(ref.read(authServiceProvider));
});

class AuthProvider {
  final AuthService _authService;

  AuthProvider(this._authService);
  Future<void> resetPassword(String email) async {
    _authService.resetPassword(email);
  }

  Future<void> resendVerification() async {
    await _authService.resendVerification();
  }

  Future<void> login({required String email, required String password}) async {
    await _authService.login(email, password);
  }

  Future<void> signup({required String email, required String password}) async {
    await _authService.signup(email, password);
  }

  Future signInWithGoogle() async {
    return await _authService.signInWithGoogle();
  }

  Future<void> logout() async {
    await _authService.logout();
  }

  Future<void> forgotPassword(String email) async {
    await _authService.resetPassword(email);
  }
}
