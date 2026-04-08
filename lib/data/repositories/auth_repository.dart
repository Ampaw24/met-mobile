import '../../domain/repositories/i_auth_repository.dart';
import '../models/user_model.dart';
import '../services/api/auth_api_service.dart';
import '../services/local/auth_local_service.dart';

class AuthRepository implements IAuthRepository {
  AuthRepository(this._apiService, this._localService);

  final AuthApiService _apiService;
  final AuthLocalService _localService;

  @override
  Future<({UserModel user, String token})> login({
    required String emailOrPhone,
    required String password,
  }) async {
    final data = await _apiService.login(
      emailOrPhone: emailOrPhone,
      password: password,
    );
    final token = data['token'] as String;
    final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
    await _localService.saveToken(token);
    await _localService.saveUserId(user.id);
    return (user: user, token: token);
  }

  @override
  Future<({UserModel user, String token})> signUp({
    required String emailOrPhone,
    required String password,
  }) async {
    final data = await _apiService.signUp(
      emailOrPhone: emailOrPhone,
      password: password,
    );
    final token = data['token'] as String;
    final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
    await _localService.saveToken(token);
    await _localService.saveUserId(user.id);
    return (user: user, token: token);
  }

  @override
  Future<void> forgotPassword(String emailOrPhone) =>
      _apiService.forgotPassword(emailOrPhone);

  @override
  Future<void> logout() async {
    await _apiService.logout();
    await _localService.clearAll();
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await _localService.getToken();
    return token != null;
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    // Will be extended when a /me endpoint is available
    return null;
  }
}
