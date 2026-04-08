import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/repository_providers.dart';
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._ref) : super(const AuthInitial()) {
    checkAuthStatus();
  }

  final Ref _ref;

  Future<void> checkAuthStatus() async {
    state = const AuthLoading();
    try {
      final repo = _ref.read(authRepositoryProvider);
      final isAuth = await repo.isAuthenticated();
      if (isAuth) {
        final user = await repo.getCurrentUser();
        if (user != null) {
          state = AuthAuthenticated(user);
        } else {
          state = const AuthUnauthenticated();
        }
      } else {
        state = const AuthUnauthenticated();
      }
    } catch (_) {
      state = const AuthUnauthenticated();
    }
  }

  Future<void> login({
    required String emailOrPhone,
    required String password,
  }) async {
    state = const AuthLoading();
    try {
      final result = await _ref.read(authRepositoryProvider).login(
            emailOrPhone: emailOrPhone,
            password: password,
          );
      state = AuthAuthenticated(result.user);
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  Future<void> signUp({
    required String emailOrPhone,
    required String password,
  }) async {
    state = const AuthLoading();
    try {
      final result = await _ref.read(authRepositoryProvider).signUp(
            emailOrPhone: emailOrPhone,
            password: password,
          );
      state = AuthAuthenticated(result.user);
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  Future<void> logout() async {
    try {
      await _ref.read(authRepositoryProvider).logout();
    } catch (_) {}
    state = const AuthUnauthenticated();
  }
}

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(ref),
);
