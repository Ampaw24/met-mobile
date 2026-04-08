import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_state.dart';
import 'auth_viewmodel.dart';

class SignUpFormState {
  const SignUpFormState({
    this.emailOrPhone = '',
    this.password = '',
    this.confirmPassword = '',
    this.obscurePassword = true,
    this.obscureConfirm = true,
    this.isLoading = false,
    this.errorMessage,
  });

  final String emailOrPhone;
  final String password;
  final String confirmPassword;
  final bool obscurePassword;
  final bool obscureConfirm;
  final bool isLoading;
  final String? errorMessage;

  SignUpFormState copyWith({
    String? emailOrPhone,
    String? password,
    String? confirmPassword,
    bool? obscurePassword,
    bool? obscureConfirm,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SignUpFormState(
      emailOrPhone: emailOrPhone ?? this.emailOrPhone,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirm: obscureConfirm ?? this.obscureConfirm,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class SignUpNotifier extends StateNotifier<SignUpFormState> {
  SignUpNotifier(this._ref) : super(const SignUpFormState());

  final Ref _ref;

  void setEmailOrPhone(String v) =>
      state = state.copyWith(emailOrPhone: v, clearError: true);
  void setPassword(String v) =>
      state = state.copyWith(password: v, clearError: true);
  void setConfirmPassword(String v) =>
      state = state.copyWith(confirmPassword: v, clearError: true);
  void toggleObscurePassword() =>
      state = state.copyWith(obscurePassword: !state.obscurePassword);
  void toggleObscureConfirm() =>
      state = state.copyWith(obscureConfirm: !state.obscureConfirm);

  Future<void> submit() async {
    if (state.password != state.confirmPassword) {
      state = state.copyWith(errorMessage: 'Passwords do not match');
      return;
    }
    state = state.copyWith(isLoading: true, clearError: true);
    await _ref.read(authNotifierProvider.notifier).signUp(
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

final signUpNotifierProvider =
    StateNotifierProvider.autoDispose<SignUpNotifier, SignUpFormState>(
  (ref) => SignUpNotifier(ref),
);
