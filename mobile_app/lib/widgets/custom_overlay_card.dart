import 'package:flutter/material.dart';

import '../core/app_export.dart';

/**
 * CustomOverlayCard - A reusable overlay card component with Arabic text support
 * 
 * Features:
 * - Semi-transparent background overlay
 * - Arabic text with Cairo font family
 * - Customizable styling and colors
 * - Tap interaction support
 * - Responsive design with proper scaling
 * - RTL text alignment support
 * 
 * @param text - The Arabic text to display
 * @param onTap - Optional callback when card is tapped
 * @param backgroundColor - Background color with transparency
 * @param textStyle - Custom text styling
 * @param padding - Internal padding of the card
 * @param borderRadius - Corner radius for rounded appearance
 * @param width - Width of the card
 * @param height - Height of the card
 */
class CustomOverlayCard extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final double? width;
  final double? height;

  const CustomOverlayCard({
    Key? key,
    required this.text,
    this.onTap,
    this.backgroundColor,
    this.textStyle,
    this.padding,
    this.borderRadius,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? 270.h,
        height: height ?? 88.h,
        padding:
            padding ??
            EdgeInsets.only(top: 16.h, right: 78.h, bottom: 16.h, left: 16.h),
        decoration: BoxDecoration(
          color: backgroundColor ?? Color(0x77000000),
          borderRadius: BorderRadius.circular(borderRadius ?? 16.h),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style:
                  textStyle ??
                  TextStyleHelper.instance.headline24BoldCairo.copyWith(
                    color: appTheme.whiteCustom,
                    height: 1.88,
                  ),
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
    );
  }
}
