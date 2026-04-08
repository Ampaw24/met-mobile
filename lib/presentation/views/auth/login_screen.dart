import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/router/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/utils/validators.dart';
import '../../viewmodels/auth/login_viewmodel.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_password_field.dart';
import '../../widgets/app_text_field.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      ref.read(loginNotifierProvider.notifier).submit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginNotifierProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxxl),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: AppSpacing.huge),
                // Logo + App name
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.shopping_bag_outlined,
                          color: AppColors.white, size: 28),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text('VibeMarket',
                        style: AppTypography.titleLarge
                            .copyWith(color: AppColors.primary)),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxxl),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Email or Phone Number',
                      style: AppTypography.titleMedium),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextField(
                  hint: 'Enter your email or phone number',
                  prefixIcon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  onChanged:
                      ref.read(loginNotifierProvider.notifier).setEmailOrPhone,
                  validator: AppValidators.emailOrPhone,
                ),
                const SizedBox(height: AppSpacing.lg),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Password', style: AppTypography.titleMedium),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppPasswordField(
                  hint: 'Enter your password',
                  textInputAction: TextInputAction.done,
                  onChanged:
                      ref.read(loginNotifierProvider.notifier).setPassword,
                  validator: AppValidators.password,
                ),
                const SizedBox(height: AppSpacing.sm),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () =>
                        context.goNamed(AppRoutes.forgotPasswordName),
                    child: const Text('Forgot Password?'),
                  ),
                ),
                if (state.errorMessage != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    state.errorMessage!,
                    style: AppTypography.bodySmall
                        .copyWith(color: AppColors.error),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: 'Login',
                  onPressed: _submit,
                  isLoading: state.isLoading,
                ),
                const SizedBox(height: AppSpacing.xl),
                _OrDivider(),
                const SizedBox(height: AppSpacing.lg),
                _SocialButton(
                  label: 'Continue with Google',
                  icon: Icons.g_mobiledata,
                  onPressed: () {},
                ),
                const SizedBox(height: AppSpacing.sm),
                _SocialButton(
                  label: 'Continue with Apple',
                  icon: Icons.apple,
                  onPressed: () {},
                ),
                const SizedBox(height: AppSpacing.sm),
                _SocialButton(
                  label: 'Continue with Facebook',
                  icon: Icons.facebook,
                  onPressed: () {},
                ),
                const SizedBox(height: AppSpacing.xxl),
                GestureDetector(
                  onTap: () => context.goNamed(AppRoutes.signUpName),
                  child: RichText(
                    text: TextSpan(
                      style: AppTypography.bodyMedium,
                      children: [
                        const TextSpan(
                            text: "Don't have an account? ",
                            style:
                                TextStyle(color: AppColors.textSecondary)),
                        TextSpan(
                          text: 'Sign Up',
                          style: AppTypography.link,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxxl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text('or',
              style: AppTypography.bodySmall
                  .copyWith(color: AppColors.textSecondary)),
        ),
        const Expanded(child: Divider(color: AppColors.border)),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppSpacing.buttonHeight,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 22, color: AppColors.textPrimary),
        label: Text(label,
            style: AppTypography.titleMedium
                .copyWith(color: AppColors.textPrimary)),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          backgroundColor: AppColors.white,
        ),
      ),
    );
  }
}
