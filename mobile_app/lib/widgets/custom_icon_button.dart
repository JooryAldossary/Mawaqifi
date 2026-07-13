import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * A customizable icon button widget that supports various styling options.
 * 
 * Features:
 * - Configurable icon, size, and colors
 * - Tap handling with onTap callback
 * - Responsive design using SizeUtils
 * - Consistent image handling via CustomImageView
 * 
 * @param iconPath - Path to the icon asset (SVG, PNG, etc.)
 * @param width - Width of the button
 * @param height - Height of the button  
 * @param backgroundColor - Background color of the button
 * @param padding - Internal padding of the button
 * @param borderRadius - Border radius for rounded corners
 * @param onTap - Callback function when button is tapped
 */
class CustomIconButton extends StatelessWidget {
  CustomIconButton({
    Key? key,
    this.iconPath,
    this.width,
    this.height,
    this.backgroundColor,
    this.padding,
    this.borderRadius,
    this.onTap,
  }) : super(key: key);

  /// Path to the icon asset (SVG, PNG, network URL, etc.)
  final String? iconPath;

  /// Width of the button
  final double? width;

  /// Height of the button
  final double? height;

  /// Background color of the button
  final Color? backgroundColor;

  /// Internal padding of the button
  final EdgeInsetsGeometry? padding;

  /// Border radius for rounded corners
  final BorderRadius? borderRadius;

  /// Callback function triggered when button is tapped
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: borderRadius ?? BorderRadius.circular(32.h),
      child: Container(
        width: width ?? 64.h,
        height: height ?? 64.h,
        padding: padding ?? EdgeInsets.all(16.h),
        decoration: BoxDecoration(
          color: backgroundColor ?? Color(0xFFE5E7EB),
          borderRadius: borderRadius ?? BorderRadius.circular(32.h),
        ),
        child: CustomImageView(
          imagePath: iconPath ?? ImageConstant.imgIconGray60001,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
