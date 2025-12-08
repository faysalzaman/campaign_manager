import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';

/// Reusable wrapper around `IntlPhoneField` to centralize styling and behavior.
class AppPhoneField extends StatelessWidget {
  final TextEditingController? controller;
  final String initialCountryCode;
  final bool disableLengthCheck;
  final ValueChanged<PhoneNumber>? onChanged;

  const AppPhoneField({
    super.key,
    this.controller,
    this.initialCountryCode = 'US',
    this.disableLengthCheck = true,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      child: IntlPhoneField(
        controller: controller,
        style: const TextStyle(color: AppColors.textMedium, fontSize: 14),

        decoration: InputDecoration(
          hintText: '000 0000 000',
          hintStyle: const TextStyle(color: AppColors.textMedium, fontSize: 14),
          counterText: '',
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.border, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: AppColors.primaryDark,
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.error, width: 1.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.error, width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            // vertical: 16,
          ),
        ),
        initialCountryCode: initialCountryCode,
        disableLengthCheck: disableLengthCheck,
        dropdownIconPosition: IconPosition.trailing,
        flagsButtonPadding: const EdgeInsets.only(left: 12),
        onChanged: onChanged,
      ),
    );
  }
}
