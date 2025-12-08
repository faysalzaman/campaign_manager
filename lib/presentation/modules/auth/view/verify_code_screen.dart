import 'dart:async';

import 'package:campaign_manager/core/utils/app_navigator.dart';
import 'package:campaign_manager/presentation/modules/auth/view/change_password_screen.dart';
import 'package:campaign_manager/presentation/widgets/dialogs/app_dialog.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';
import 'package:campaign_manager/presentation/widgets/global/app_scaffold.dart';
import 'package:campaign_manager/presentation/widgets/buttons/app_gradient_button.dart';
import 'package:campaign_manager/presentation/modules/auth/widget/auth_card.dart';

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key, required this.email, this.onVerified});

  /// The email address where the code was sent
  final String email;

  /// Callback when code is verified successfully
  final void Function(String code)? onVerified;

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final _pinController = TextEditingController();
  final _focusNode = FocusNode();

  Timer? _timer;
  int _remainingSeconds = 15;
  bool _canResend = false;
  String _otpCode = '';

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _pinController.dispose();
    _focusNode.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _remainingSeconds = 15;
    _canResend = false;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      }
    });
  }

  String get _formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  String get _maskedEmail {
    final parts = widget.email.split('@');
    if (parts.length != 2) return widget.email;

    final name = parts[0];
    final domain = parts[1];

    if (name.length <= 2) {
      return '${name[0]}*****@$domain';
    }

    return '${name.substring(0, 2)}*****@$domain';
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
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Spacer(flex: 1),
              // White card container
              AuthCard(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Verify Code',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'A 6-digit code was sent to your email $_maskedEmail. Enter the code to verify it\'s you',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textMedium,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // OTP Input using Pinput
                      Center(
                        child: Pinput(
                          length: 6,
                          controller: _pinController,
                          focusNode: _focusNode,
                          defaultPinTheme: _defaultPinTheme,
                          focusedPinTheme: _focusedPinTheme,
                          submittedPinTheme: _submittedPinTheme,
                          showCursor: true,
                          onCompleted: (pin) {
                            setState(() {
                              _otpCode = pin;
                            });
                          },
                          onChanged: (value) {
                            setState(() {
                              _otpCode = value;
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Timer and Resend Code
                      Row(
                        children: [
                          Text(
                            _formattedTime,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textDark,
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: _canResend ? _handleResendCode : null,
                            child: Text(
                              'Resend Code',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: _canResend
                                    ? AppColors.primaryDark
                                    : AppColors.textMedium,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // Continue button
                      AppGradientButton(
                        title: 'Continue',
                        buttonState: _otpCode.length == 6
                            ? GradientButtonState.idle
                            : GradientButtonState.disabled,
                        onPressed: _otpCode.length == 6 ? _handleVerify : null,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Change Email card
              AuthCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Text(
                      'Not you?',
                      style: TextStyle(color: AppColors.textDark, fontSize: 14),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: _handleChangeEmail,
                      child: const Text(
                        'Change Email',
                        style: TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }

  PinTheme get _defaultPinTheme => PinTheme(
    width: 50,
    height: 50,
    textStyle: const TextStyle(
      fontSize: 18,
      color: AppColors.textDark,
      fontWeight: FontWeight.w500,
    ),
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.border, width: 1.5),
      borderRadius: BorderRadius.circular(12),
    ),
  );

  PinTheme get _focusedPinTheme => _defaultPinTheme.copyWith(
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.primaryDark, width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
  );

  PinTheme get _submittedPinTheme => _defaultPinTheme.copyWith(
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.primary, width: 1.5),
      borderRadius: BorderRadius.circular(12),
    ),
  );

  void _handleVerify() {
    if (_otpCode.length == 6) {
      AppDialog.show(
        context: context,
        primaryButtonText: "Change Password",
        onPrimaryPressed: () {
          AppNavigator.push(
            context,
            ChangePasswordScreen(
              onPasswordChanged: (password) {
                // Handle password change success
                print('New password: $password');
              },
            ),
          );
        },
        type: AppDialogType.success,
        title: 'Code Verified',
        description:
            'Your account has been verified. Please change your password to make it more secure',
        showSecondaryButton: true,
        secondaryButtonText: 'Cancel',
        onSecondaryPressed: () {
          Navigator.of(context).pop();
        },
      );
    }
  }

  void _handleResendCode() {
    if (_canResend) {
      _startTimer();
      debugPrint('Resending code to: ${widget.email}');
    }
  }

  void _handleChangeEmail() {
    Navigator.of(context).pop();
  }
}
