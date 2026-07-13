import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomBottomBar - A reusable bottom navigation bar component
 * 
 * Features:
 * - Supports 4 navigation items with Arabic labels
 * - Handles active/inactive states with different icons and colors
 * - Provides tap callbacks for navigation
 * - Responsive design with SizeUtils
 * 
 * @param bottomBarItemList - List of navigation items
 * @param selectedIndex - Currently selected tab index
 * @param onChanged - Callback function when tab is tapped
 */
class CustomBottomBar extends StatelessWidget {
  CustomBottomBar({
    Key? key,
    required this.bottomBarItemList,
    required this.onChanged,
    this.selectedIndex = 0,
  }) : super(key: key);

  /// List of bottom bar items with their properties
  final List<CustomBottomBarItem> bottomBarItemList;

  /// Current selected index of the bottom bar
  final int selectedIndex;

  /// Callback function triggered when a bottom bar item is tapped
  final Function(int) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      margin: EdgeInsets.only(left: 38.h, right: 42.h, bottom: 18.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(bottomBarItemList.length, (index) {
          final isSelected = selectedIndex == index;
          final item = bottomBarItemList[index];

          return InkWell(
            onTap: () {
              onChanged(index);
            },
            child: _buildBottomBarItem(item, isSelected),
          );
        }),
      ),
    );
  }

  /// Builds individual bottom bar item with icon and text
  Widget _buildBottomBarItem(CustomBottomBarItem item, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 2.h),
          child: CustomImageView(
            imagePath: isSelected ? item.activeIcon : item.icon,
            height: 24.h,
            width: 24.h,
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          item.title ?? "",
          style: TextStyleHelper.instance.body12RegularCairo.copyWith(
            color: isSelected ? Color(0xFF9DD6EF) : appTheme.gray_600_01,
            height: 1.92,
          ),
        ),
      ],
    );
  }
}

/// Item data model for custom bottom bar
class CustomBottomBarItem {
  CustomBottomBarItem({this.icon, this.activeIcon, this.title, this.routeName});

  /// Path to the default/inactive state icon
  final String? icon;

  /// Path to the active state icon
  final String? activeIcon;

  /// Title text shown below the icon
  final String? title;

  /// Route name for navigation
  final String? routeName;
}
