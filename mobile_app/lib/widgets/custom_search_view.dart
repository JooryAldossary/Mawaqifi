import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * A customizable search view component with support for hint text, suffix icon, 
 * and form validation. Designed for search functionality with Arabic RTL support.
 * 
 * @param hintText - Placeholder text shown in the search field
 * @param suffixIcon - Icon displayed on the right side of the search field
 * @param controller - TextEditingController to manage the input text
 * @param onChanged - Callback function triggered when text changes
 * @param validator - Function to validate the input text
 * @param fillColor - Background color of the search field
 * @param hintStyle - Text style for the hint text
 * @param textStyle - Text style for the input text
 * @param contentPadding - Internal padding for the search field
 * @param borderRadius - Border radius for rounded corners
 * @param onTap - Callback function triggered when the field is tapped
 * @param readOnly - Whether the field is read-only
 * @param autofocus - Whether the field should auto-focus
 */
class CustomSearchView extends StatelessWidget {
  CustomSearchView({
    Key? key,
    this.hintText,
    this.suffixIcon,
    this.controller,
    this.onChanged,
    this.validator,
    this.fillColor,
    this.hintStyle,
    this.textStyle,
    this.contentPadding,
    this.borderRadius,
    this.onTap,
    this.readOnly,
    this.autofocus,
  }) : super(key: key);

  /// Placeholder text shown in the search field
  final String? hintText;

  /// Icon displayed on the right side of the search field
  final String? suffixIcon;

  /// TextEditingController to manage the input text
  final TextEditingController? controller;

  /// Callback function triggered when text changes
  final Function(String)? onChanged;

  /// Function to validate the input text
  final String? Function(String?)? validator;

  /// Background color of the search field
  final Color? fillColor;

  /// Text style for the hint text
  final TextStyle? hintStyle;

  /// Text style for the input text
  final TextStyle? textStyle;

  /// Internal padding for the search field
  final EdgeInsets? contentPadding;

  /// Border radius for rounded corners
  final double? borderRadius;

  /// Callback function triggered when the field is tapped
  final VoidCallback? onTap;

  /// Whether the field is read-only
  final bool? readOnly;

  /// Whether the field should auto-focus
  final bool? autofocus;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      validator: validator,
      onTap: onTap,
      readOnly: readOnly ?? false,
      autofocus: autofocus ?? false,
      textAlign: TextAlign.right,
      keyboardType: TextInputType.text,
      style:
          textStyle ??
          TextStyleHelper.instance.body14RegularCairo.copyWith(
            color: appTheme.gray_600,
          ),
      decoration: InputDecoration(
        hintText: hintText ?? "ابحث عن الوجهة",
        hintStyle:
            hintStyle ??
            TextStyleHelper.instance.body14RegularCairo.copyWith(
              color: appTheme.gray_600,
            ),
        suffixIcon: suffixIcon != null
            ? Padding(
                padding: EdgeInsets.all(12.h),
                child: CustomImageView(
                  imagePath: suffixIcon!,
                  height: 12.h,
                  width: 12.h,
                ),
              )
            : Padding(
                padding: EdgeInsets.all(12.h),
                child: CustomImageView(
                  imagePath: ImageConstant.imgVector,
                  height: 12.h,
                  width: 12.h,
                ),
              ),
        filled: true,
        fillColor: fillColor ?? Color(0xFFFFFFFF),
        contentPadding:
            contentPadding ??
            EdgeInsets.only(top: 4.h, right: 24.h, bottom: 4.h, left: 12.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 20.h),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 20.h),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 20.h),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 20.h),
          borderSide: BorderSide(color: appTheme.redCustom, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 20.h),
          borderSide: BorderSide(color: appTheme.redCustom, width: 1),
        ),
      ),
    );
  }
}
