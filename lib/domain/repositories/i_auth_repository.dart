import '../../data/models/user_model.dart';

abstract class IAuthRepository {
  Future<({UserModel user, String token})> login({
    required String emailOrPhone,
    required String password,
  });

  Future<({UserModel user, String token})> signUp({
    required String emailOrPhone,
    required String password,
  });

  Future<void> forgotPassword(String emailOrPhone);

  Future<void> logout();

  Future<bool> isAuthenticated();

  Future<UserModel?> getCurrentUser();
}
