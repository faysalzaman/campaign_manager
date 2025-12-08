import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';
import 'package:campaign_manager/core/utils/app_loading.dart';

enum GradientButtonState { idle, loading, disabled }

class AppGradientButton extends StatelessWidget {
  const AppGradientButton({
    super.key,
    required this.title,
    this.onPressed,
    this.gradient,
    this.textColor,
    this.height,
    this.width,
    this.fontSize,
    this.borderRadius,
    this.buttonState = GradientButtonState.idle,
    this.leadingIcon,
    this.trailingIcon,
  });

  final String title;
  final VoidCallback? onPressed;
  final Gradient? gradient;
  final Color? textColor;
  final double? height;
  final double? width;
  final double? fontSize;
  final double? borderRadius;
  final GradientButtonState buttonState;
  final IconData? leadingIcon;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    final isDisabled = buttonState == GradientButtonState.disabled;
    final isLoading = buttonState == GradientButtonState.loading;

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 45,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: isDisabled
              ? LinearGradient(
                  colors: [Colors.grey.shade400, Colors.grey.shade300],
                )
              : (gradient ?? AppColors.primaryGradient),
          borderRadius: BorderRadius.circular(borderRadius ?? 28),
        ),
        child: ElevatedButton(
          onPressed: isDisabled || isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            disabledBackgroundColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 28),
            ),
          ),
          child: _buildChild(),
        ),
      ),
    );
  }

  Widget _buildChild() {
    if (buttonState == GradientButtonState.loading) {
      return SizedBox(
        height: 24,
        width: 24,
        child: AppLoading(color: textColor ?? AppColors.textDark),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (leadingIcon != null) ...[
          Icon(leadingIcon, color: textColor ?? AppColors.textDark, size: 20),
          const SizedBox(width: 8),
        ],
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: fontSize ?? 16,
            fontWeight: FontWeight.w600,
            color: textColor ?? AppColors.textDark,
          ),
        ),
        if (trailingIcon != null) ...[
          const SizedBox(width: 8),
          Icon(trailingIcon, color: textColor ?? AppColors.textDark, size: 20),
        ],
      ],
    );
  }
}
