import 'package:flutter/material.dart';

LightCodeColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();

/// Helper class for managing themes and colors.

// ignore_for_file: must_be_immutable
class ThemeHelper {
  // The current app theme
  var _appTheme = "lightCode";

  // A map of custom color themes supported by the app
  Map<String, LightCodeColors> _supportedCustomColor = {
    'lightCode': LightCodeColors(),
  };

  // A map of color schemes supported by the app
  Map<String, ColorScheme> _supportedColorScheme = {
    'lightCode': ColorSchemes.lightCodeColorScheme,
  };

  /// Returns the lightCode colors for the current theme.
  LightCodeColors _getThemeColors() {
    return _supportedCustomColor[_appTheme] ?? LightCodeColors();
  }

  /// Returns the current theme data.
  ThemeData _getThemeData() {
    var colorScheme =
        _supportedColorScheme[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
    );
  }

  /// Returns the lightCode colors for the current theme.
  LightCodeColors themeColor() => _getThemeColors();

  /// Returns the current theme data.
  ThemeData themeData() => _getThemeData();
}

class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light();
}

class LightCodeColors {
  // App Colors
  Color get black_900 => Color(0xFF000000);
  Color get gray_500 => Color(0xFF9D9D9D);
  Color get white_A700 => Color(0xFFFFFFFF);
  Color get gray_600 => Color(0xFF828282);
  Color get blue_gray_300 => Color(0xFF99A1AF);
  Color get blue_200 => Color(0xFF9DD6EF);
  Color get blue_gray_100 => Color(0xFFD6D6D6);
  Color get blue_gray_800 => Color(0xFF4B4D53);
  Color get gray_400 => Color(0xFFB5B8BF);
  Color get gray_50 => Color(0xFFF9F9FF);
  Color get gray_900 => Color(0xFF101727);
  Color get amber_600 => Color(0xFFEAB308);
  Color get blue_gray_700 => Color(0xFF4A5565);
  Color get blue_A700 => Color(0xFF155DFC);
  Color get blue_gray_500 => Color(0xFF697282);
  Color get blue_gray_700_01 => Color(0xFF495565);
  Color get purple_A200 => Color(0xFFC62DE0);
  Color get green_A700 => Color(0xFF22C55E);
  Color get red_600 => Color(0xFFE03C3C);
  Color get gray_600_01 => Color(0xFF6A7282);
  Color get gray_200 => Color(0xFFE5E7EB);
  Color get gray_300 => Color(0xFFE3E4E8);
  Color get gray_300_01 => Color(0xFFDFDFDF);
  Color get blue_gray_800_01 => Color(0xFF2D414A);
  Color get indigo_800 => Color(0xFF1B388E);
  Color get gray_100 => Color(0xFFEFF6FF);
  Color get black_900_01 => Color(0xFF0A0A0A);
  Color get gray_900_01 => Color(0xFF101828);
  Color get gray_100_01 => Color(0xFFF2F3F6);
  Color get indigo_50 => Color(0xFFE4E6EB);
  Color get gray_100_02 => Color(0xFFF3F3F5);
  Color get gray_600_02 => Color(0xFF717182);
  Color get blue_gray_100_01 => Color(0xFFD1D5DC);
  Color get gray_50_01 => Color(0xFFF9FAFB);
  Color get deep_orange_900 => Color(0xFF973C00);
  Color get yellow_50 => Color(0xFFFFFBEB);
  Color get gray_400_01 => Color(0xFFB2B4B6);
  Color get red_A700 => Color(0xFFDC0C0C);
  Color get red_700 => Color(0xFFDB2727);
  Color get blue_gray_100_02 => Color(0xFFD1D1DD);
  Color get blue_100 => Color(0xFFBDDAFF);
  Color get red_900 => Color(0xFF7E2A0C);
  Color get deep_orange_A400 => Color(0xFFF54900);
  Color get deep_orange_900_01 => Color(0xFF9F2D00);
  Color get orange_100 => Color(0xFFFFD6A8);
  Color get yellow_50_01 => Color(0xFFFFF7ED);
  Color get teal_900 => Color(0xFF016630);
  Color get green_A700_01 => Color(0xFF00A63E);
  Color get green_900 => Color(0xFF0D542B);
  Color get green_A100 => Color(0xFFB9F8CF);
  Color get gray_100_03 => Color(0xFFF0FDF4);
  Color get red_A700_01 => Color(0xFFE7000B);
  Color get red_100 => Color(0xFFFFC9C9);

  // Additional Colors
  Color get transparentCustom => Colors.transparent;
  Color get greenCustom => Colors.green;
  Color get redCustom => Colors.red;
  Color get whiteCustom => Colors.white;
  Color get blackCustom => Colors.black;
  Color get greyCustom => Colors.grey;
  Color get colorFF006C => Color(0xFF006C35);
  Color get color3F0000 => Color(0x3F000000);
  Color get color770000 => Color(0x77000000);
  Color get color190000 => Color(0x19000000);
  Color get color669DD6 => Color(0x669DD6EF);

  // Color Shades - Each shade has its own dedicated constant
  Color get grey200 => Colors.grey.shade200;
  Color get grey100 => Colors.grey.shade100;
  Color get grey400 => Colors.grey.shade400;
  Color get grey300 => Colors.grey.shade300;
}
