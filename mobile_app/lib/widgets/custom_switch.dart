import 'package:flutter/material.dart';
import '../core/app_export.dart';

/**
 * A customizable switch widget that provides consistent styling and behavior
 * across the application with support for different themes and states.
 * 
 * @param value - The current state of the switch (true/false)
 * @param onChanged - Callback function when switch state changes
 * @param activeColor - Color when switch is in active/on state
 * @param inactiveThumbColor - Color of thumb when switch is inactive
 * @param inactiveTrackColor - Color of track when switch is inactive
 * @param margin - External spacing around the switch
 * @param isEnabled - Whether the switch is interactive
 */
class CustomSwitch extends StatelessWidget {
  CustomSwitch({
    Key? key,
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.inactiveThumbColor,
    this.inactiveTrackColor,
    this.margin,
    this.isEnabled = true,
  }) : super(key: key);

  /// Current state of the switch (true for on, false for off)
  final bool value;

  /// Callback function triggered when switch state changes
  final Function(bool)? onChanged;

  /// Color when switch is in active/on state
  final Color? activeColor;

  /// Color of the thumb when switch is inactive/off
  final Color? inactiveThumbColor;

  /// Color of the track when switch is inactive/off
  final Color? inactiveTrackColor;

  /// External margin around the switch
  final EdgeInsetsGeometry? margin;

  /// Whether the switch is enabled for interaction
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? EdgeInsets.only(top: 6.h),
      child: Switch(
        value: value,
        onChanged: isEnabled ? onChanged : null,
        activeThumbColor: activeColor ?? Theme.of(context).primaryColor,
        inactiveThumbColor: inactiveThumbColor ?? appTheme.grey400,
        inactiveTrackColor: inactiveTrackColor ?? appTheme.grey300,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
