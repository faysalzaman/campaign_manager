import 'package:campaign_manager/core/utils/app_navigator.dart';
import 'package:campaign_manager/presentation/modules/auth/view/verify_code_screen.dart';
import 'package:flutter/material.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';
import 'package:campaign_manager/presentation/widgets/buttons/app_gradient_button.dart';
import 'package:campaign_manager/presentation/widgets/text_fields/app_text_field.dart';

/// A bottom sheet widget for email verification
///
/// Shows a modal bottom sheet with:
/// - Close button
/// - Title "Verify your Email"
/// - Subtitle
/// - Email input field
/// - Continue button
class EmailVerificationBottomSheet extends StatefulWidget {
  const EmailVerificationBottomSheet({
    super.key,
    this.onContinue,
    this.onClose,
    this.initialEmail,
  });

  /// Callback when continue button is pressed with the entered email
  final void Function(String email)? onContinue;

  /// Callback when close button is pressed
  final VoidCallback? onClose;

  /// Initial email to prefill in the text field
  final String? initialEmail;

  /// Shows the email verification bottom sheet
  static Future<String?> show(
    BuildContext context, {
    String? initialEmail,
  }) async {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: EmailVerificationBottomSheet(
          initialEmail: initialEmail,
          onContinue: (email) => Navigator.of(context).pop(email),
          onClose: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }

  @override
  State<EmailVerificationBottomSheet> createState() =>
      _EmailVerificationBottomSheetState();
}

class _EmailVerificationBottomSheetState
    extends State<EmailVerificationBottomSheet> {
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFDF6F6), // Light pink-tinted background
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Close button
              Align(
                alignment: Alignment.topLeft,
                child: GestureDetector(
                  onTap: widget.onClose ?? () => Navigator.of(context).pop(),
                  child: Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.close,
                      size: 24,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Title
              const Text(
                'Verify your Email',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),

              // Subtitle
              const Text(
                "Enter your email to verify if it's you",
                style: TextStyle(fontSize: 14, color: AppColors.textMedium),
              ),
              const SizedBox(height: 24),

              // Email input field
              AppTextField(
                controller: _emailController,
                hintText: 'example@email.com',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 24),

              // Continue button
              AppGradientButton(title: 'Continue', onPressed: _handleContinue),
            ],
          ),
        ),
      ),
    );
  }

  void _handleContinue() {
    final email = _emailController.text.trim();

    widget.onContinue?.call(email);
    AppNavigator.push(
      context,
      VerifyCodeScreen(
        email: 'example@email.com',
        onVerified: (code) {
          // Handle verification
          print('Code verified: $code');
        },
      ),
    );
  }
}
