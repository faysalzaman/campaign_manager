import 'package:campaign_manager/core/utils/app_navigator.dart';
import 'package:campaign_manager/presentation/modules/auth/view/signup_screen.dart';
import 'package:campaign_manager/presentation/modules/auth/widget/email_verification_bottom_sheet.dart';
import 'package:campaign_manager/presentation/widgets/global/app_scaffold.dart';
import 'package:campaign_manager/presentation/widgets/dialogs/app_dialog.dart';
import 'package:flutter/material.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';
import 'package:campaign_manager/presentation/widgets/buttons/app_gradient_button.dart';
import 'package:campaign_manager/presentation/widgets/buttons/app_social_button.dart';
import 'package:campaign_manager/presentation/widgets/text_fields/app_text_field.dart';
import 'package:campaign_manager/presentation/modules/auth/widget/auth_card.dart';
import 'package:campaign_manager/presentation/modules/auth/widget/auth_footer_link.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                flex: 6,
                child: AuthCard(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Sign In',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Provide your credentials to login to your account',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textMedium,
                          ),
                        ),
                        const SizedBox(height: 32),
                        // Email field
                        AppTextField(
                          controller: _emailController,
                          hintText: 'example@email.com',
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 16),
                        // Password field
                        AppTextField(
                          controller: _passwordController,
                          hintText: 'Password',
                          obscureText: _obscurePassword,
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
                        const SizedBox(height: 12),
                        // Forgot Password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              // Handle forgot password
                            },
                            child: const Text(
                              'Forgot Password',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Login button with gradient
                        AppGradientButton(
                          title: 'Login',
                          onPressed: () {
                            // Handle login
                            _handleLogin();
                          },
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
                                onPressed: () {
                                  // Handle Google login

                                  AppDialog.showError(
                                    context: context,
                                    title: 'Invalid email or password',
                                    description:
                                        'Please try again with the correct email and password',
                                    primaryButtonText: 'Retry',
                                    secondaryButtonText: 'Cancel',
                                    onPrimaryPressed: () {
                                      Navigator.of(context).pop();
                                      // Retry logic
                                    },
                                    onSecondaryPressed: () =>
                                        Navigator.of(context).pop(),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: AppSocialButton(
                                type: SocialButtonType.apple,
                                onPressed: () {
                                  // Handle Apple login
                                  AppDialog.showSuccess(
                                    context: context,
                                    title: 'Password Changed',
                                    description:
                                        'Your password has been changed successfully. You can continue with app now',
                                    buttonText: 'Continue',
                                    onPressed: () =>
                                        Navigator.of(context).pop(),
                                  );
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
              // Create account link
              AuthFooterLink(
                message: "Don't have an account? ",
                actionText: 'Create Account',
                onActionTap: () {
                  // Navigate to create account
                  AppNavigator.push(context, SignupScreen());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleLogin() async {
    // Validate inputs
    // final email = _emailController.text.trim();
    // final phone = _phoneController.text.trim();
    // final password = _passwordController.text;
    // final confirmPassword = _confirmPasswordController.text;

    // if (email.isEmpty ||
    //     phone.isEmpty ||
    //     password.isEmpty ||
    //     confirmPassword.isEmpty) {
    //   // Show error dialog
    //   return;
    // }

    // if (password != confirmPassword) {
    //   // Show password mismatch error
    //   return;
    // }

    // Show email verification bottom sheet
    final verifiedEmail = await EmailVerificationBottomSheet.show(
      context,
      initialEmail: _emailController.text,
    );

    if (verifiedEmail != null) {
      // Proceed with signup
    }

    // Handle signup logic
    // debugPrint('Signing up with email: $email, phone: $_completePhoneNumber');
  }
}
