import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/router/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/utils/validators.dart';
import '../../viewmodels/auth/signup_viewmodel.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_password_field.dart';
import '../../widgets/app_text_field.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      ref.read(signUpNotifierProvider.notifier).submit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(signUpNotifierProvider);
    final notifier = ref.read(signUpNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => context.pop(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xxxl),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Create Your Account',
                          style: AppTypography.headlineLarge),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Join our vibrant marketplace in a few simple steps.',
                        style: AppTypography.bodyMedium
                            .copyWith(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: AppSpacing.xxxl),
                      // Illustration placeholder
                      Center(
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusFull),
                          ),
                          child: const Icon(Icons.shopping_bag_outlined,
                              color: AppColors.primary, size: 52),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxxl),
                      Text('Email or Phone Number',
                          style: AppTypography.titleMedium),
                      const SizedBox(height: AppSpacing.sm),
                      AppTextField(
                        hint: 'Enter your email or phone number',
                        prefixIcon: Icons.mail_outline,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        onChanged: notifier.setEmailOrPhone,
                        validator: AppValidators.emailOrPhone,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text('Password', style: AppTypography.titleMedium),
                      const SizedBox(height: AppSpacing.sm),
                      AppPasswordField(
                        hint: 'Create a strong password',
                        textInputAction: TextInputAction.next,
                        onChanged: notifier.setPassword,
                        validator: AppValidators.password,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text('Confirm Password',
                          style: AppTypography.titleMedium),
                      const SizedBox(height: AppSpacing.sm),
                      AppPasswordField(
                        hint: 'Re-enter your password',
                        textInputAction: TextInputAction.done,
                        onChanged: notifier.setConfirmPassword,
                        validator: AppValidators.confirmPassword(
                            state.password),
                      ),
                      if (state.errorMessage != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Text(state.errorMessage!,
                            style: AppTypography.bodySmall
                                .copyWith(color: AppColors.error)),
                      ],
                      const SizedBox(height: AppSpacing.xxl),
                      AppButton(
                        label: 'Sign Up',
                        onPressed: _submit,
                        isLoading: state.isLoading,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Center(
                        child: GestureDetector(
                          onTap: () =>
                              context.goNamed(AppRoutes.loginName),
                          child: RichText(
                            text: TextSpan(
                              style: AppTypography.bodyMedium,
                              children: [
                                const TextSpan(
                                    text: 'Already have an account? ',
                                    style: TextStyle(
                                        color: AppColors.textSecondary)),
                                TextSpan(
                                    text: 'Log In',
                                    style: AppTypography.link),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxxl),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
