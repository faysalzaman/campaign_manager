import 'package:campaign_manager/presentation/modules/auth/cubit/auth_cubit.dart';
import 'package:campaign_manager/presentation/modules/auth/cubit/auth_state.dart';
import 'package:campaign_manager/presentation/widgets/dialogs/app_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';
import 'package:campaign_manager/presentation/widgets/global/app_scaffold.dart';
import 'package:campaign_manager/presentation/widgets/buttons/app_gradient_button.dart';
import 'package:campaign_manager/presentation/widgets/buttons/app_social_button.dart';
import 'package:campaign_manager/presentation/widgets/text_fields/app_text_field.dart';
import 'package:campaign_manager/presentation/widgets/text_fields/app_phone_field.dart';
import 'package:campaign_manager/presentation/modules/auth/widget/auth_card.dart';
import 'package:campaign_manager/presentation/modules/auth/widget/auth_footer_link.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String _completePhoneNumber = '';

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSignupSuccess) {
          // Show success message
          AppDialog.showSuccess(
            context: context,
            title: 'Account Created!',
            description:
                state.message ?? 'Your account has been created successfully.',
            buttonText: 'Continue to Login',
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
              Navigator.of(context).pop(); // Go back to login
            },
          );
        } else if (state is AuthSignupError) {
          // Show error message
          AppDialog.showError(
            context: context,
            title: 'Signup Failed',
            description: state.error,
            showSecondaryButton: false,
            primaryButtonText: 'OK',
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return AppScaffold(
          customGradient: AppColors.primaryGradientVertical,
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradientVertical,
            ),
            child: SafeArea(
              child: Column(
                children: [
                  const Spacer(flex: 1),
                  // White card container
                  Expanded(
                    flex: 9,
                    child: AuthCard(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Create Account',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Provide your credentials to create your new account',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textMedium,
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Email field
                            AppTextField(
                              controller: _emailController,
                              hintText: 'example@email.com',
                              keyboardType: TextInputType.emailAddress,
                              enabled: !isLoading,
                            ),

                            const SizedBox(height: 16),

                            // Phone input with country code (wrapped)
                            AppPhoneField(
                              controller: _phoneController,
                              initialCountryCode: 'PK',
                              disableLengthCheck: true,
                              onChanged: (phone) {
                                _completePhoneNumber = phone.completeNumber;
                              },
                            ),

                            const SizedBox(height: 16),

                            // Password field
                            AppTextField(
                              controller: _passwordController,
                              hintText: 'Password',
                              obscureText: _obscurePassword,
                              enabled: !isLoading,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: AppColors.textMedium,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Confirm Password field
                            AppTextField(
                              controller: _confirmPasswordController,
                              hintText: 'Confirm Password',
                              obscureText: _obscureConfirmPassword,
                              enabled: !isLoading,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscureConfirmPassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: AppColors.textMedium,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscureConfirmPassword =
                                        !_obscureConfirmPassword;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Create Account button
                            AppGradientButton(
                              title: 'Create Account',
                              buttonState: isLoading
                                  ? GradientButtonState.loading
                                  : GradientButtonState.idle,
                              onPressed: isLoading ? null : _handleSignup,
                            ),
                            const SizedBox(height: 24),

                            // Or Login with
                            const Center(
                              child: Text(
                                'Or Login with',
                                style: TextStyle(
                                  color: AppColors.textMedium,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Social login buttons
                            Row(
                              children: [
                                Expanded(
                                  child: AppSocialButton(
                                    type: SocialButtonType.google,
                                    onPressed: isLoading
                                        ? null
                                        : () {
                                            // Handle Google signup
                                          },
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: AppSocialButton(
                                    type: SocialButtonType.apple,
                                    onPressed: isLoading
                                        ? null
                                        : () {
                                            // Handle Apple signup
                                          },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Spacer(flex: 1),
                  // Login link
                  AuthFooterLink(
                    message: "Already have an account? ",
                    actionText: 'Login',
                    onActionTap: () {
                      if (!isLoading) {
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _handleSignup() {
    // Validate inputs
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      return;
    }

    if (password.length < 6) {
      AppDialog.showError(
        context: context,
        title: 'Weak Password',
        description: 'Password must be at least 6 characters long.',
        showSecondaryButton: false,
        primaryButtonText: 'OK',
      );
      return;
    }

    if (password != confirmPassword) {
      AppDialog.showError(
        context: context,
        title: 'Password Mismatch',
        description: 'Passwords do not match. Please try again.',
        showSecondaryButton: false,
        primaryButtonText: 'OK',
      );
      return;
    }

    // Call signup via AuthCubit
    context.read<AuthCubit>().signUp(
      email: email,
      password: password,
      phone: _completePhoneNumber.isNotEmpty ? _completePhoneNumber : null,
    );
  }
}
