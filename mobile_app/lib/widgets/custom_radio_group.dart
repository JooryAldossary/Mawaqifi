import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomRadioGroup - A reusable radio button group widget that supports multiple selection options
 * with customizable icons, spacing, and selection callbacks.
 * 
 * Features:
 * - Generic type support for different value types
 * - Customizable selected/unselected icons
 * - Configurable spacing between options
 * - Selection state management with callbacks
 * - Responsive design with proper touch targets
 * - Support for custom labels and values
 * 
 * @param options - List of radio options containing label and value
 * @param selectedValue - Currently selected value
 * @param onChanged - Callback function when selection changes
 * @param selectedIcon - Icon path for selected state
 * @param unselectedIcon - Icon path for unselected state
 * @param spacing - Vertical spacing between radio options
 * @param iconSize - Size of the radio button icons
 * @param isEnabled - Whether the radio group is enabled for interaction
 */
class CustomRadioGroup<T> extends StatelessWidget {
  const CustomRadioGroup({
    Key? key,
    required this.options,
    this.selectedValue,
    this.onChanged,
    this.selectedIcon,
    this.unselectedIcon,
    this.spacing,
    this.iconSize,
    this.isEnabled,
    this.textStyle,
    this.crossAxisAlignment,
  }) : super(key: key);

  /// List of radio options with label and value
  final List<CustomRadioOption<T>> options;

  /// Currently selected value
  final T? selectedValue;

  /// Callback function when selection changes
  final ValueChanged<T?>? onChanged;

  /// Icon path for selected radio button state
  final String? selectedIcon;

  /// Icon path for unselected radio button state
  final String? unselectedIcon;

  /// Vertical spacing between radio options
  final double? spacing;

  /// Size of the radio button icons
  final double? iconSize;

  /// Whether the radio group is enabled for interaction
  final bool? isEnabled;

  /// Text style for option labels
  final TextStyle? textStyle;

  /// Cross axis alignment for the column
  final CrossAxisAlignment? crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(options.length, (index) {
        final option = options[index];
        final isSelected = selectedValue == option.value;
        final isFirst = index == 0;

        return GestureDetector(
          onTap: (isEnabled ?? true) && onChanged != null
              ? () => onChanged!(option.value)
              : null,
          child: Container(
            margin: EdgeInsets.only(top: isFirst ? 0 : (spacing ?? 10.h)),
            child: _buildRadioOption(context, option, isSelected),
          ),
        );
      }),
    );
  }

  Widget _buildRadioOption(
    BuildContext context,
    CustomRadioOption<T> option,
    bool isSelected,
  ) {
    if (option.label != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildRadioIcon(isSelected),
          SizedBox(width: 8.h),
          Flexible(
            child: Text(
              option.label!,
              style:
                  textStyle ??
                  TextStyleHelper.instance.body14.copyWith(
                    color: (isEnabled ?? true)
                        ? appTheme.blackCustom
                        : appTheme.greyCustom,
                  ),
            ),
          ),
        ],
      );
    } else {
      return _buildRadioIcon(isSelected);
    }
  }

  Widget _buildRadioIcon(bool isSelected) {
    return CustomImageView(
      imagePath: isSelected
          ? (selectedIcon ?? ImageConstant.imgRadiobuttonSelected)
          : (unselectedIcon ?? ImageConstant.imgRadiobutton),
      width: iconSize ?? 20.h,
      height: iconSize ?? 20.h,
    );
  }
}

/// Data model for radio button options
class CustomRadioOption<T> {
  const CustomRadioOption({required this.value, this.label});

  /// Value associated with this radio option
  final T value;

  /// Optional label text for the radio option
  final String? label;
}
