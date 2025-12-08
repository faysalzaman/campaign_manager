// ignore_for_file: use_build_context_synchronously

import 'package:campaign_manager/core/constants/constants.dart';
import 'package:campaign_manager/core/utils/app_navigator.dart';
import 'package:campaign_manager/presentation/modules/auth/view/signin_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToAuth();
  }

  Future<void> _navigateToAuth() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      AppNavigator.pushReplacement(context, const SigninScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade200, width: 2),
            // dual shadows create a 3D raised effect
            boxShadow: [
              BoxShadow(
                color: Colors.white,
                offset: const Offset(-8, -8),
                blurRadius: 16,
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                offset: const Offset(8, 8),
                blurRadius: 18,
                spreadRadius: 0,
              ),
            ],
            gradient: const LinearGradient(
              colors: [Colors.white, Colors.white],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: ClipOval(
              child: Image.asset(
                kAppLogo,
                fit: BoxFit.contain,
                width: 120,
                height: 120,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
