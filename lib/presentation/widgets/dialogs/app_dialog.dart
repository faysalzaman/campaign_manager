import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';
import 'package:campaign_manager/presentation/widgets/buttons/app_gradient_button.dart';

enum AppDialogType { success, error, warning, info }

class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.type,
    required this.title,
    required this.description,
    this.primaryButtonText,
    this.secondaryButtonText,
    this.onPrimaryPressed,
    this.onSecondaryPressed,
    this.showSecondaryButton = false,
    this.barrierDismissible = true,
    this.primaryButtonFontSize = 12,
    this.secondaryButtonFontSize = 12,
  });

  final AppDialogType type;
  final String title;
  final String description;
  final String? primaryButtonText;
  final String? secondaryButtonText;
  final VoidCallback? onPrimaryPressed;
  final VoidCallback? onSecondaryPressed;
  final bool showSecondaryButton;
  final bool barrierDismissible;
  final double primaryButtonFontSize;
  final double secondaryButtonFontSize;

  /// Show the dialog (platform specific)
  static Future<T?> show<T>({
    required BuildContext context,
    required AppDialogType type,
    required String title,
    required String description,
    String? primaryButtonText,
    String? secondaryButtonText,
    VoidCallback? onPrimaryPressed,
    VoidCallback? onSecondaryPressed,
    bool showSecondaryButton = false,
    bool barrierDismissible = true,
  }) {
    final platform = Theme.of(context).platform;

    if (platform == TargetPlatform.iOS) {
      return _showCupertino<T>(
        context: context,
        type: type,
        title: title,
        description: description,
        primaryButtonText: primaryButtonText,
        secondaryButtonText: secondaryButtonText,
        onPrimaryPressed: onPrimaryPressed,
        onSecondaryPressed: onSecondaryPressed,
        showSecondaryButton: showSecondaryButton,
        barrierDismissible: barrierDismissible,
      );
    }

    // Default to Material (Android / others)
    return _showMaterial<T>(
      context: context,
      type: type,
      title: title,
      description: description,
      primaryButtonText: primaryButtonText,
      secondaryButtonText: secondaryButtonText,
      onPrimaryPressed: onPrimaryPressed,
      onSecondaryPressed: onSecondaryPressed,
      showSecondaryButton: showSecondaryButton,
      barrierDismissible: barrierDismissible,
    );
  }

  // Material-style top-aligned dialog (slide from top)
  static Future<T?> _showMaterial<T>({
    required BuildContext context,
    required AppDialogType type,
    required String title,
    required String description,
    String? primaryButtonText,
    String? secondaryButtonText,
    VoidCallback? onPrimaryPressed,
    VoidCallback? onSecondaryPressed,
    bool showSecondaryButton = false,
    bool barrierDismissible = true,
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: 'Dismiss',
      barrierColor: AppColors.black.withValues(alpha: 0.5),
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Align(
          alignment: Alignment.topCenter,
          child: SafeArea(
            child: Material(
              color: Colors.transparent,
              child: Padding(
                padding: const EdgeInsets.only(top: 24, left: 24, right: 24),
                child: AppDialog(
                  type: type,
                  title: title,
                  description: description,
                  primaryButtonText: primaryButtonText,
                  secondaryButtonText: secondaryButtonText,
                  onPrimaryPressed: onPrimaryPressed,
                  onSecondaryPressed: onSecondaryPressed,
                  showSecondaryButton: showSecondaryButton,
                  barrierDismissible: barrierDismissible,
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero)
              .animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
    );
  }

  // Cupertino-style dialog for iOS
  static Future<T?> _showCupertino<T>({
    required BuildContext context,
    required AppDialogType type,
    required String title,
    required String description,
    String? primaryButtonText,
    String? secondaryButtonText,
    VoidCallback? onPrimaryPressed,
    VoidCallback? onSecondaryPressed,
    bool showSecondaryButton = false,
    bool barrierDismissible = true,
  }) {
    return showCupertinoDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) {
        final titleWidget = Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: _cupertinoIconColor(type),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _cupertinoIcon(type),
                color: AppColors.white,
                size: 16,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: _getTitleColorStatic(type),
              ),
            ),
          ],
        );

        return CupertinoAlertDialog(
          title: titleWidget,
          content: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              description,
              style: const TextStyle(fontSize: 12, height: 1.4),
            ),
          ),
          actions: <Widget>[
            if (showSecondaryButton)
              CupertinoDialogAction(
                onPressed:
                    onSecondaryPressed ?? () => Navigator.of(context).pop(),
                child: Text(
                  textAlign: TextAlign.center,
                  secondaryButtonText ?? 'Cancel',
                  style: TextStyle(fontSize: 10, color: AppColors.red),
                ),
              ),
            CupertinoDialogAction(
              onPressed: onPrimaryPressed ?? () => Navigator.of(context).pop(),
              isDefaultAction: true,
              child: Text(
                textAlign: TextAlign.center,
                primaryButtonText ??
                    (showSecondaryButton ? 'Retry' : 'Continue'),
                style: TextStyle(fontSize: 10, color: AppColors.primary),
              ),
            ),
          ],
        );
      },
    );
  }

  static IconData _cupertinoIcon(AppDialogType type) {
    switch (type) {
      case AppDialogType.success:
        return Icons.check;
      case AppDialogType.error:
        return Icons.priority_high;
      case AppDialogType.warning:
        return Icons.warning_amber_rounded;
      case AppDialogType.info:
        return Icons.info_outline;
    }
  }

  static Color _cupertinoIconColor(AppDialogType type) {
    switch (type) {
      case AppDialogType.success:
        return AppColors.success;
      case AppDialogType.error:
        return AppColors.error;
      case AppDialogType.warning:
        return AppColors.warning;
      case AppDialogType.info:
        return AppColors.primary;
    }
  }

  static Color _getTitleColorStatic(AppDialogType type) {
    switch (type) {
      case AppDialogType.success:
        return AppColors.success;
      case AppDialogType.error:
        return AppColors.error;
      case AppDialogType.warning:
        return AppColors.warning;
      case AppDialogType.info:
        return AppColors.primary;
    }
  }

  /// Convenience method for success dialog
  static Future<T?> showSuccess<T>({
    required BuildContext context,
    required String title,
    required String description,
    String buttonText = 'Continue',
    VoidCallback? onPressed,
    bool barrierDismissible = true,
  }) {
    return show<T>(
      context: context,
      type: AppDialogType.success,
      title: title,
      description: description,
      primaryButtonText: buttonText,
      onPrimaryPressed: onPressed ?? () => Navigator.of(context).pop(),
      barrierDismissible: barrierDismissible,
    );
  }

  /// Convenience method for error dialog
  static Future<T?> showError<T>({
    required BuildContext context,
    required String title,
    required String description,
    String primaryButtonText = 'Retry',
    String secondaryButtonText = 'Cancel',
    VoidCallback? onPrimaryPressed,
    VoidCallback? onSecondaryPressed,
    bool showSecondaryButton = true,
    bool barrierDismissible = true,
  }) {
    return show<T>(
      context: context,
      type: AppDialogType.error,
      title: title,
      description: description,
      primaryButtonText: primaryButtonText,
      secondaryButtonText: secondaryButtonText,
      onPrimaryPressed: onPrimaryPressed ?? () => Navigator.of(context).pop(),
      onSecondaryPressed:
          onSecondaryPressed ?? () => Navigator.of(context).pop(),
      showSecondaryButton: showSecondaryButton,
      barrierDismissible: barrierDismissible,
    );
  }

  /// Convenience method for warning dialog
  static Future<T?> showWarning<T>({
    required BuildContext context,
    required String title,
    required String description,
    String primaryButtonText = 'Confirm',
    String secondaryButtonText = 'Cancel',
    VoidCallback? onPrimaryPressed,
    VoidCallback? onSecondaryPressed,
    bool showSecondaryButton = true,
    bool barrierDismissible = true,
  }) {
    return show<T>(
      context: context,
      type: AppDialogType.warning,
      title: title,
      description: description,
      primaryButtonText: primaryButtonText,
      secondaryButtonText: secondaryButtonText,
      onPrimaryPressed: onPrimaryPressed ?? () => Navigator.of(context).pop(),
      onSecondaryPressed:
          onSecondaryPressed ?? () => Navigator.of(context).pop(),
      showSecondaryButton: showSecondaryButton,
      barrierDismissible: barrierDismissible,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.15),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            _buildIcon(),
            const SizedBox(height: 16),
            // Title
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _getTitleColor(),
              ),
            ),
            const SizedBox(height: 8),
            // Description
            Text(
              description,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textMedium,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            // Buttons
            _buildButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    IconData iconData;
    Color backgroundColor;
    Color iconColor;

    switch (type) {
      case AppDialogType.success:
        iconData = Icons.check;
        backgroundColor = AppColors.success;
        iconColor = AppColors.white;
        break;
      case AppDialogType.error:
        iconData = Icons.priority_high;
        backgroundColor = AppColors.error;
        iconColor = AppColors.white;
        break;
      case AppDialogType.warning:
        iconData = Icons.warning_amber_rounded;
        backgroundColor = AppColors.warning;
        iconColor = AppColors.white;
        break;
      case AppDialogType.info:
        iconData = Icons.info_outline;
        backgroundColor = AppColors.primary;
        iconColor = AppColors.white;
        break;
    }

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      child: Icon(iconData, color: iconColor, size: 28),
    );
  }

  Color _getTitleColor() {
    switch (type) {
      case AppDialogType.success:
        return AppColors.success;
      case AppDialogType.error:
        return AppColors.error;
      case AppDialogType.warning:
        return AppColors.warning;
      case AppDialogType.info:
        return AppColors.primary;
    }
  }

  Widget _buildButtons(BuildContext context) {
    if (showSecondaryButton) {
      return Row(
        children: [
          // Secondary button (Cancel)
          Expanded(
            child: SizedBox(
              height: 40,
              child: OutlinedButton(
                onPressed:
                    onSecondaryPressed ?? () => Navigator.of(context).pop(),
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColors.grey200,
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Text(
                  secondaryButtonText ?? 'Cancel',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Primary button (Retry/Confirm)
          Expanded(
            child: SizedBox(
              height: 40,
              child: OutlinedButton(
                onPressed:
                    onPrimaryPressed ?? () => Navigator.of(context).pop(),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  side: BorderSide(color: _getPrimaryButtonColor(), width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Text(
                  primaryButtonText ?? 'Retry',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: _getPrimaryButtonColor(),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    } else {
      // Single button (Success dialog style)
      return AppGradientButton(
        title: primaryButtonText ?? 'Continue',
        height: 48,
        onPressed: onPrimaryPressed ?? () => Navigator.of(context).pop(),
      );
    }
  }

  Color _getPrimaryButtonColor() {
    switch (type) {
      case AppDialogType.success:
        return AppColors.success;
      case AppDialogType.error:
        return AppColors.success; // Green for Retry button as in screenshot
      case AppDialogType.warning:
        return AppColors.warning;
      case AppDialogType.info:
        return AppColors.primary;
    }
  }
}
