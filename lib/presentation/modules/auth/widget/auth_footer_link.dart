import 'package:flutter/material.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';

class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.message,
    required this.actionText,
    required this.onActionTap,
    this.messageColor,
    this.actionColor,
  });

  final String message;
  final String actionText;
  final VoidCallback onActionTap;
  final Color? messageColor;
  final Color? actionColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            message,
            style: TextStyle(
              color: messageColor ?? AppColors.textDark,
              fontSize: 14,
            ),
          ),
          GestureDetector(
            onTap: onActionTap,
            child: Text(
              actionText,
              style: TextStyle(
                color: actionColor ?? AppColors.primaryDark,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
