import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomEditText - A reusable text input widget that supports various styling options
 * 
 * @param controller - TextEditingController for managing text input
 * @param placeholder - Placeholder text to display when field is empty
 * @param validator - Function to validate input text
 * @param keyboardType - Type of keyboard to display
 * @param onTap - Callback function when field is tapped (useful for date pickers)
 * @param textAlign - Text alignment within the field
 * @param maxLines - Maximum number of lines for multiline input
 * @param backgroundColor - Background color of the input field
 * @param borderColor - Border color of the input field
 * @param borderRadius - Border radius of the input field
 * @param textStyle - Text style for the input text
 * @param placeholderStyle - Text style for the placeholder text
 * @param rightIcon - Icon to display on the right side of the field
 * @param padding - Internal padding of the input field
 * @param margin - External margin around the input field
 * @param isReadOnly - Whether the field is read-only
 * @param isEnabled - Whether the field is enabled for interaction
 */
class CustomEditText extends StatelessWidget {
  const CustomEditText({
    Key? key,
    this.controller,
    this.placeholder,
    this.validator,
    this.keyboardType,
    this.onTap,
    this.textAlign,
    this.maxLines,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.textStyle,
    this.placeholderStyle,
    this.rightIcon,
    this.padding,
    this.margin,
    this.isReadOnly,
    this.isEnabled,
  }) : super(key: key);

  final TextEditingController? controller;
  final String? placeholder;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final VoidCallback? onTap;
  final TextAlign? textAlign;
  final int? maxLines;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final TextStyle? textStyle;
  final TextStyle? placeholderStyle;
  final String? rightIcon;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final bool? isReadOnly;
  final bool? isEnabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? EdgeInsets.zero,
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType ?? TextInputType.text,
        onTap: onTap,
        textAlign: textAlign ?? TextAlign.start,
        maxLines: maxLines ?? 1,
        readOnly: isReadOnly ?? false,
        enabled: isEnabled ?? true,
        style:
            textStyle ??
            TextStyleHelper.instance.body14RegularCairo.copyWith(
              color: appTheme.black_900,
            ),
        decoration: InputDecoration(
          hintText: placeholder,
          hintStyle:
              placeholderStyle ??
              TextStyleHelper.instance.body14RegularCairo.copyWith(
                color: appTheme.gray_600,
              ),
          filled: true,
          fillColor: backgroundColor ?? Color(0xFFFFFFFF),
          contentPadding:
              padding ?? EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
          suffixIcon: rightIcon != null
              ? Padding(
                  padding: EdgeInsets.all(12.h),
                  child: CustomImageView(
                    imagePath: rightIcon!,
                    height: 20.h,
                    width: 18.h,
                  ),
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0xFFDFDFDF),
              width: 1.h,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0xFFDFDFDF),
              width: 1.h,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0xFFDFDFDF),
              width: 1.h,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.h),
            borderSide: BorderSide(color: appTheme.redCustom, width: 1.h),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.h),
            borderSide: BorderSide(color: appTheme.redCustom, width: 1.h),
          ),
        ),
      ),
    );
  }
}
