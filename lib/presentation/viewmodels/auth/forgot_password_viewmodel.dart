import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/repository_providers.dart';

class ForgotPasswordState {
  const ForgotPasswordState({
    this.emailOrPhone = '',
    this.isLoading = false,
    this.isSuccess = false,
    this.errorMessage,
  });

  final String emailOrPhone;
  final bool isLoading;
  final bool isSuccess;
  final String? errorMessage;

  ForgotPasswordState copyWith({
    String? emailOrPhone,
    bool? isLoading,
    bool? isSuccess,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ForgotPasswordState(
      emailOrPhone: emailOrPhone ?? this.emailOrPhone,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class ForgotPasswordNotifier extends StateNotifier<ForgotPasswordState> {
  ForgotPasswordNotifier(this._ref) : super(const ForgotPasswordState());

  final Ref _ref;

  void setEmailOrPhone(String v) =>
      state = state.copyWith(emailOrPhone: v, clearError: true);

  Future<void> submit() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await _ref
          .read(authRepositoryProvider)
          .forgotPassword(state.emailOrPhone);
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state =
          state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }
}

final forgotPasswordNotifierProvider = StateNotifierProvider.autoDispose<
    ForgotPasswordNotifier, ForgotPasswordState>(
  (ref) => ForgotPasswordNotifier(ref),
);
