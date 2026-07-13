import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomButton - A flexible button component that supports various configurations
 * including left/right icons, different colors, borders, shadows, and responsive design.
 * 
 * @param text - The button text content
 * @param onPressed - Callback function when button is pressed
 * @param width - Button width (required for proper layout)
 * @param height - Button height
 * @param leftIcon - Path to left side icon
 * @param rightIcon - Path to right side icon
 * @param backgroundColor - Button background color
 * @param textColor - Button text color
 * @param borderColor - Button border color
 * @param borderWidth - Button border width
 * @param borderRadius - Button border radius
 * @param fontSize - Text font size
 * @param fontWeight - Text font weight
 * @param padding - Internal button padding
 * @param hasShadow - Whether to show shadow effect
 * @param shadowColor - Shadow color
 * @param shadowBlur - Shadow blur radius
 * @param shadowOffset - Shadow offset
 * @param isFlexible - Whether button should be flexible in width
 */
class CustomButton extends StatelessWidget {
  const CustomButton({
    Key? key,
    required this.text,
    this.onPressed,
    required this.width,
    this.height,
    this.leftIcon,
    this.rightIcon,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.borderWidth,
    this.borderRadius,
    this.fontSize,
    this.fontWeight,
    this.padding,
    this.hasShadow,
    this.shadowColor,
    this.shadowBlur,
    this.shadowOffset,
    this.isFlexible,
  }) : super(key: key);

  /// The text displayed on the button
  final String text;

  /// Callback function triggered when button is pressed
  final VoidCallback? onPressed;

  /// Width of the button (required)
  final double width;

  /// Height of the button
  final double? height;

  /// Path to the left icon
  final String? leftIcon;

  /// Path to the right icon
  final String? rightIcon;

  /// Background color of the button
  final Color? backgroundColor;

  /// Text color of the button
  final Color? textColor;

  /// Border color of the button
  final Color? borderColor;

  /// Border width of the button
  final double? borderWidth;

  /// Border radius of the button
  final double? borderRadius;

  /// Font size of the button text
  final double? fontSize;

  /// Font weight of the button text
  final FontWeight? fontWeight;

  /// Internal padding of the button
  final EdgeInsetsGeometry? padding;

  /// Whether to show shadow effect
  final bool? hasShadow;

  /// Shadow color
  final Color? shadowColor;

  /// Shadow blur radius
  final double? shadowBlur;

  /// Shadow offset
  final Offset? shadowOffset;

  /// Whether button should be flexible in width
  final bool? isFlexible;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isFlexible == true ? null : width,
      height: height ?? 36.h,
      decoration: BoxDecoration(
        color: backgroundColor ?? appTheme.whiteCustom,
        border: Border.all(
          color: borderColor ?? Color(0xFF9D9D9D),
          width: borderWidth ?? 1.h,
        ),
        borderRadius: BorderRadius.circular(borderRadius ?? 8.h),
        boxShadow: hasShadow == true
            ? [
                BoxShadow(
                  color: shadowColor ?? Color(0x3F000000),
                  blurRadius: shadowBlur ?? 4.h,
                  offset: shadowOffset ?? Offset(0, 4.h),
                ),
              ]
            : null,
      ),
      child: Material(
        color: appTheme.transparentCustom,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(borderRadius ?? 8.h),
          child: Padding(
            padding:
                padding ??
                EdgeInsets.symmetric(horizontal: 14.h, vertical: 2.h),
            child: Row(
              mainAxisSize: isFlexible == true
                  ? MainAxisSize.min
                  : MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leftIcon != null) ...[
                  CustomImageView(
                    imagePath: leftIcon!,
                    height: 18.h,
                    width: 22.h,
                  ),
                  SizedBox(width: 8.h),
                ],
                Flexible(
                  child: Text(
                    text,
                    style: TextStyleHelper.instance.bodyTextCairo.copyWith(
                      color: textColor ?? appTheme.blackCustom,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (rightIcon != null) ...[
                  SizedBox(width: 8.h),
                  CustomImageView(
                    imagePath: rightIcon!,
                    height: 18.h,
                    width: 20.h,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
