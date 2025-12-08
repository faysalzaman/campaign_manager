import 'package:campaign_manager/presentation/modules/auth/widget/email_verification_bottom_sheet.dart';
import 'package:flutter/material.dart';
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
                          onPressed: _handleSignup,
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
                                  // Handle Google signup
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: AppSocialButton(
                                type: SocialButtonType.apple,
                                onPressed: () {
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
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleSignup() async {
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
