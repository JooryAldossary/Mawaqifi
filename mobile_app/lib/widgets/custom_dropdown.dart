import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomDropdown - A reusable dropdown component with left icon support
 * 
 * Features:
 * - Customizable dropdown items
 * - Left icon/image support with flexible dimensions
 * - Form validation support
 * - Consistent styling with rounded borders
 * - Responsive design using SizeUtils
 * - RTL text support
 * 
 * @param items - List of dropdown items to display
 * @param value - Currently selected value
 * @param onChanged - Callback when selection changes
 * @param hintText - Placeholder text when no item is selected
 * @param leftIcon - Path to left icon/image
 * @param validator - Validation function for form validation
 * @param leftIconWidth - Width of the left icon
 * @param leftIconHeight - Height of the left icon
 */
class CustomDropdown extends StatelessWidget {
  CustomDropdown({
    Key? key,
    required this.items,
    this.value,
    this.onChanged,
    this.hintText,
    this.leftIcon,
    this.validator,
    this.leftIconWidth,
    this.leftIconHeight,
  }) : super(key: key);

  /// List of dropdown items to display
  final List<DropdownMenuItem<String>> items;

  /// Currently selected value
  final String? value;

  /// Callback function when selection changes
  final ValueChanged<String?>? onChanged;

  /// Placeholder text displayed when no item is selected
  final String? hintText;

  /// Path to the left icon/image
  final String? leftIcon;

  /// Validation function for form validation
  final String? Function(String?)? validator;

  /// Width of the left icon
  final double? leftIconWidth;

  /// Height of the left icon
  final double? leftIconHeight;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      items: items,
      onChanged: onChanged,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText ?? "المركبات",
        hintStyle: TextStyleHelper.instance.title16LightMontserrat,
        prefixIcon: leftIcon != null
            ? Container(
                padding: EdgeInsets.all(12.h),
                child: CustomImageView(
                  imagePath: leftIcon!,
                  width: leftIconWidth?.h ?? 24.h,
                  height: leftIconHeight?.h ?? 18.h,
                ),
              )
            : null,
        filled: true,
        fillColor: appTheme.gray_50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.h),
          borderSide: BorderSide(color: appTheme.gray_400, width: 2.h),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.h),
          borderSide: BorderSide(color: appTheme.gray_400, width: 2.h),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.h),
          borderSide: BorderSide(color: appTheme.gray_400, width: 2.h),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.h),
          borderSide: BorderSide(color: appTheme.redCustom, width: 2.h),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.h),
          borderSide: BorderSide(color: appTheme.redCustom, width: 2.h),
        ),
        contentPadding: EdgeInsets.only(
          top: 16.h,
          right: 12.h,
          bottom: 16.h,
          left: leftIcon != null ? 40.h : 16.h,
        ),
      ),
      style: TextStyleHelper.instance.title16LightMontserrat,
      icon: Icon(
        Icons.keyboard_arrow_down,
        color: appTheme.blue_gray_800,
        size: 24.h,
      ),
      isExpanded: true,
    );
  }
}
