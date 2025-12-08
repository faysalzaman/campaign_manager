import 'package:campaign_manager/core/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';

class LogoWidget extends StatefulWidget {
  const LogoWidget({super.key});

  @override
  State<LogoWidget> createState() => _LogoWidgetState();
}

class _LogoWidgetState extends State<LogoWidget> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Image.asset(
      kAppLogo,
      scale: 3,
      color: isDark ? AppColors.lightBackground : AppColors.primaryDark,
    );
  }
}
