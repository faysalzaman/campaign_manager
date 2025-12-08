import 'package:flutter/material.dart';
import 'package:campaign_manager/core/constants/app_colors.dart';

class CustomDropdownFormField extends StatelessWidget {
  final String? value;
  final List<String> items;
  final String hintText;
  final String labelText;
  final IconData? prefixIcon;
  final void Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final bool? enabled;
  final double? height;
  final double? width;
  final double? hintTextSize;
  final double? labelTextSize;
  final double? fontSize;

  const CustomDropdownFormField({
    super.key,
    this.value,
    required this.items,
    required this.hintText,
    this.labelText = '',
    this.prefixIcon,
    this.onChanged,
    this.validator,
    this.enabled = true,
    this.height,
    this.width,
    this.hintTextSize,
    this.labelTextSize,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 50,
      child: DropdownButtonFormField<String>(
        value: value,
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(
              item,
              style: TextStyle(
                fontSize: fontSize ?? 14,
                color: isDarkTheme ? AppColors.textLight : AppColors.textDark,
              ),
            ),
          );
        }).toList(),
        onChanged: enabled == true ? onChanged : null,
        validator: validator,
        style: TextStyle(
          fontSize: fontSize ?? 14,
          color: isDarkTheme ? AppColors.textLight : AppColors.textDark,
        ),
        dropdownColor: isDarkTheme ? AppColors.grey900 : AppColors.white,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: hintTextSize ?? 12,
            color: isDarkTheme
                ? AppColors.textLight.withValues(alpha: 0.7)
                : AppColors.textMedium,
          ),
          labelStyle: TextStyle(
            fontSize: labelTextSize ?? 12,
            color: isDarkTheme ? AppColors.textLight : AppColors.textDark,
          ),
          labelText: labelText.isNotEmpty ? labelText : null,
          prefixIcon: prefixIcon != null
              ? Icon(
                  prefixIcon,
                  color: isDarkTheme ? AppColors.textLight : AppColors.textDark,
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: isDarkTheme ? AppColors.grey700 : AppColors.grey300,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: isDarkTheme ? AppColors.grey700 : AppColors.grey300,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: isDarkTheme ? AppColors.primaryLight : AppColors.primary,
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.error, width: 2),
          ),
          filled: true,
          fillColor: isDarkTheme ? AppColors.grey900 : AppColors.grey100,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 10,
          ),
        ),
        icon: Icon(
          Icons.arrow_drop_down,
          color: isDarkTheme ? AppColors.textLight : AppColors.textDark,
        ),
        iconSize: 24,
        isExpanded: true,
      ),
    );
  }
}
