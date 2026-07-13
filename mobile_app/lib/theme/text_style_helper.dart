import 'package:flutter/material.dart';
import '../core/app_export.dart';

/// A helper class for managing text styles in the application
class TextStyleHelper {
  static TextStyleHelper? _instance;

  TextStyleHelper._();

  static TextStyleHelper get instance {
    _instance ??= TextStyleHelper._();
    return _instance!;
  }

  // Headline Styles
  // Medium-large text styles for section headers

  TextStyle get headline24BoldCairo => TextStyle(
    fontSize: 24.fSize,
    fontWeight: FontWeight.w700,
    fontFamily: 'Cairo',
    color: appTheme.gray_900,
  );

  // Title Styles
  // Medium text styles for titles and subtitles

  TextStyle get title20RegularRoboto => TextStyle(
    fontSize: 20.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Roboto',
  );

  TextStyle get title18BoldCairo => TextStyle(
    fontSize: 18.fSize,
    fontWeight: FontWeight.w700,
    fontFamily: 'Cairo',
    color: appTheme.black_900,
  );

  TextStyle get title16BoldCairo => TextStyle(
    fontSize: 16.fSize,
    fontWeight: FontWeight.w700,
    fontFamily: 'Cairo',
    color: appTheme.black_900,
  );

  TextStyle get title16RegularCairo => TextStyle(
    fontSize: 16.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Cairo',
    color: appTheme.black_900_01,
  );

  TextStyle get title16LightMontserrat => TextStyle(
    fontSize: 16.fSize,
    fontWeight: FontWeight.w300,
    fontFamily: 'Montserrat',
    color: appTheme.blue_gray_800,
  );

  // Body Styles
  // Standard text styles for body content

  TextStyle get body15RegularCairo => TextStyle(
    fontSize: 15.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Cairo',
  );

  TextStyle get body14 => TextStyle(fontSize: 14.fSize);

  TextStyle get body14RegularCairo => TextStyle(
    fontSize: 14.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Cairo',
  );

  TextStyle get body14BoldCairo => TextStyle(
    fontSize: 14.fSize,
    fontWeight: FontWeight.w700,
    fontFamily: 'Cairo',
    color: appTheme.indigo_800,
  );

  TextStyle get body14MediumCairo => TextStyle(
    fontSize: 14.fSize,
    fontWeight: FontWeight.w500,
    fontFamily: 'Cairo',
    color: appTheme.greenCustom,
  );

  TextStyle get body14RegularArimo => TextStyle(
    fontSize: 14.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Arimo',
    color: appTheme.blue_gray_700,
  );

  TextStyle get body13RegularCairo => TextStyle(
    fontSize: 13.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Cairo',
    color: appTheme.black_900,
  );

  TextStyle get body12RegularCairo => TextStyle(
    fontSize: 12.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Cairo',
  );

  // Label Styles
  // Small text styles for labels, captions, and hints

  TextStyle get label11RegularCairo => TextStyle(
    fontSize: 11.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Cairo',
    color: appTheme.indigo_800,
  );

  TextStyle get label10RegularCairo => TextStyle(
    fontSize: 10.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Cairo',
    color: appTheme.whiteCustom,
  );

  TextStyle get label8RegularCairo => TextStyle(
    fontSize: 8.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Cairo',
    color: appTheme.whiteCustom,
  );

  // Other Styles
  // Miscellaneous text styles without specified font size

  TextStyle get bodyTextBoldCairo => TextStyle(
    fontWeight: FontWeight.w700,
    fontFamily: 'Cairo',
    color: appTheme.black_900,
  );

  TextStyle get bodyTextCairo => TextStyle(fontFamily: 'Cairo');
}
