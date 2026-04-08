import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_state.dart';
import 'auth_viewmodel.dart';

class LoginFormState {
  const LoginFormState({
    this.emailOrPhone = '',
    this.password = '',
    this.obscurePassword = true,
    this.isLoading = false,
    this.errorMessage,
  });

  final String emailOrPhone;
  final String password;
  final bool obscurePassword;
  final bool isLoading;
  final String? errorMessage;

  LoginFormState copyWith({
    String? emailOrPhone,
    String? password,
    bool? obscurePassword,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return LoginFormState(
      emailOrPhone: emailOrPhone ?? this.emailOrPhone,
      password: password ?? this.password,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class LoginNotifier extends StateNotifier<LoginFormState> {
  LoginNotifier(this._ref) : super(const LoginFormState());

  final Ref _ref;

  void setEmailOrPhone(String value) =>
      state = state.copyWith(emailOrPhone: value, clearError: true);

  void setPassword(String value) =>
      state = state.copyWith(password: value, clearError: true);

  void togglePasswordVisibility() =>
      state = state.copyWith(obscurePassword: !state.obscurePassword);

  Future<void> submit() async {
    state = state.copyWith(isLoading: true, clearError: true);
    await _ref.read(authNotifierProvider.notifier).login(
          emailOrPhone: state.emailOrPhone,
          password: state.password,
        );
    final authState = _ref.read(authNotifierProvider);
    if (authState is AuthError) {
      state = state.copyWith(isLoading: false, errorMessage: authState.message);
    } else {
      state = state.copyWith(isLoading: false);
    }
  }
}

final loginNotifierProvider =
    StateNotifierProvider.autoDispose<LoginNotifier, LoginFormState>(
  (ref) => LoginNotifier(ref),
);
