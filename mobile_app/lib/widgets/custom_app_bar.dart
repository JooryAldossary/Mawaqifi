import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomAppBar - A flexible AppBar component that supports both simple and complex layouts
 * 
 * Features:
 * - Implements PreferredSizeWidget for proper AppBar integration
 * - Supports optional back button with custom callback
 * - Configurable background color with default light blue theme
 * - Optional complex layout with image stack and description text
 * - Responsive design using SizeUtils extensions
 * - Arabic text support with proper alignment
 * 
 * @param title - Optional title widget for the app bar
 * @param description - Optional description text (Arabic supported)
 * @param backgroundColor - Background color of the app bar
 * @param showBackButton - Whether to show the back navigation button
 * @param onBackPressed - Callback function when back button is pressed
 * @param showComplexLayout - Whether to display the complex image stack layout
 * @param height - Custom height for the app bar
 */
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  CustomAppBar({
    Key? key,
    this.title,
    this.description,
    this.backgroundColor,
    this.showBackButton,
    this.onBackPressed,
    this.showComplexLayout,
    this.height,
  }) : super(key: key);

  /// Optional title widget for the app bar
  final Widget? title;

  /// Optional description text (supports Arabic)
  final String? description;

  /// Background color of the app bar
  final Color? backgroundColor;

  /// Whether to show the back navigation button
  final bool? showBackButton;

  /// Callback function when back button is pressed
  final VoidCallback? onBackPressed;

  /// Whether to display the complex image stack layout
  final bool? showComplexLayout;

  /// Custom height for the app bar
  final double? height;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? Color(0xFF9DD6EF),
      elevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: height ?? 128.h,
      leading: _buildLeading(context),
      title: _buildTitle(),
      titleSpacing: 0,
      leadingWidth: (showBackButton ?? true) ? 56.h : 0,
    );
  }

  /// Build the leading widget (back button)
  Widget? _buildLeading(BuildContext context) {
    if (!(showBackButton ?? true)) return null;

    return Container(
      margin: EdgeInsets.only(left: 24.h, top: 30.h),
      child: IconButton(
        onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
        icon: CustomImageView(
          imagePath: ImageConstant.imgIconBlack900,
          height: 20.h,
          width: 16.h,
        ),
      ),
    );
  }

  /// Build the title content area
  Widget? _buildTitle() {
    if (title != null) {
      return Container(
        padding: EdgeInsets.only(right: 16.h),
        child: title,
      );
    }

    if (showComplexLayout ?? false) {
      return Container(
        padding: EdgeInsets.only(right: 16.h, top: 17.h, bottom: 17.h),
        child: Row(
          children: [
            if (showBackButton ?? true) SizedBox(width: 14.h),
            Expanded(
              child: Stack(
                children: [
                  Positioned(right: 0, top: 0, child: _buildImageStack()),
                  if (description != null)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: _buildDescriptionText(),
                    ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return null;
  }

  /// Build the complex image stack
  Widget _buildImageStack() {
    return SizedBox(
      width: 188.h,
      height: 88.h,
      child: Stack(
        children: [
          CustomImageView(
            imagePath: ImageConstant.img14,
            width: 188.h,
            height: 88.h,
            fit: BoxFit.cover,
          ),
          Positioned(
            right: 0,
            top: 8.h,
            child: CustomImageView(
              imagePath: ImageConstant.img15,
              width: 178.h,
              height: 74.h,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  /// Build the description text
  Widget _buildDescriptionText() {
    return Text(
      description ?? '',
      style: TextStyleHelper.instance.body14RegularCairo.copyWith(
        color: appTheme.black_900,
        height: 1.93,
      ),
      textAlign: TextAlign.left,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 128.h);
}
