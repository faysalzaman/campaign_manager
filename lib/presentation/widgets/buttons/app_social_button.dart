import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';

enum SocialButtonType { google, apple, facebook, twitter }

class AppSocialButton extends StatelessWidget {
  const AppSocialButton({
    super.key,
    required this.type,
    this.onPressed,
    this.height,
    this.borderRadius,
    this.borderColor,
  });

  final SocialButtonType type;
  final VoidCallback? onPressed;
  final double? height;
  final double? borderRadius;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 45,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: borderColor ?? AppColors.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12),
          ),
        ),
        child: _buildIcon(),
      ),
    );
  }

  Widget _buildIcon() {
    switch (type) {
      case SocialButtonType.google:
        return const FaIcon(
          FontAwesomeIcons.google,
          size: 24,
          color: Color(0xFFDB4437),
        );
      case SocialButtonType.apple:
        return const FaIcon(
          FontAwesomeIcons.apple,
          size: 28,
          color: AppColors.black,
        );
      case SocialButtonType.facebook:
        return const FaIcon(
          FontAwesomeIcons.facebookF,
          size: 24,
          color: Color(0xFF1877F2),
        );
      case SocialButtonType.twitter:
        return const FaIcon(
          FontAwesomeIcons.xTwitter,
          size: 24,
          color: AppColors.black,
        );
    }
  }
}
