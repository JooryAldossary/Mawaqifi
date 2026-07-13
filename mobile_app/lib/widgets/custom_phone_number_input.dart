import 'package:flutter/material.dart';

import '../core/app_export.dart';

// Modified: Removed unavailable country_code_picker import

/**
 * CustomPhoneNumberInput - A reusable phone number input widget with country code picker
 * 
 * Features:
 * - Integrated country code picker with flag display
 * - Phone number text input with validation support
 * - Customizable styling and behavior
 * - Responsive design with proper scaling
 * - Form validation support
 * 
 * @param controller - TextEditingController for the phone number input
 * @param validator - Validation function for the phone number
 * @param onCountryChanged - Callback when country code is changed
 * @param initialCountryCode - Initial country code (default: 'SA' for +966)
 * @param placeholder - Placeholder text for phone input
 * @param enabled - Whether the input is enabled
 * @param borderColor - Border color for the input fields
 * @param fillColor - Background color for the input fields
 * @param textColor - Text color for input text
 * @param placeholderColor - Color for placeholder text
 * @param borderRadius - Border radius for input fields
 * @param contentPadding - Internal padding for input fields
 */
class CustomPhoneNumberInput extends StatefulWidget {
  CustomPhoneNumberInput({
    Key? key,
    this.controller,
    this.validator,
    this.onCountryChanged,
    this.initialCountryCode,
    this.placeholder,
    this.enabled,
    this.borderColor,
    this.fillColor,
    this.textColor,
    this.placeholderColor,
    this.borderRadius,
    this.contentPadding,
  }) : super(key: key);

  /// Controller for the phone number text field
  final TextEditingController? controller;

  /// Validation function for phone number input
  final String? Function(String?)? validator;

  /// Callback when country code is changed
  // Modified: Changed CountryCode to Map<String, String> to represent country data
  final void Function(Map<String, String>)? onCountryChanged;

  /// Initial country code (default: 'SA')
  final String? initialCountryCode;

  /// Placeholder text for phone number input
  final String? placeholder;

  /// Whether the input fields are enabled
  final bool? enabled;

  /// Border color for input fields
  final Color? borderColor;

  /// Background fill color for input fields
  final Color? fillColor;

  /// Text color for input text
  final Color? textColor;

  /// Placeholder text color
  final Color? placeholderColor;

  /// Border radius for input fields
  final double? borderRadius;

  /// Content padding for input fields
  final EdgeInsets? contentPadding;

  @override
  _CustomPhoneNumberInputState createState() => _CustomPhoneNumberInputState();
}

class _CustomPhoneNumberInputState extends State<CustomPhoneNumberInput> {
  late TextEditingController _controller;
  // Modified: Changed CountryCode to Map<String, String>
  Map<String, String>? _selectedCountryCode;

  // Modified: Added simple country data map
  final Map<String, Map<String, String>> _countries = {
    'SA': {'name': 'Saudi Arabia', 'dialCode': '+966', 'flag': '🇸🇦'},
    'AE': {'name': 'United Arab Emirates', 'dialCode': '+971', 'flag': '🇦🇪'},
    'US': {'name': 'United States', 'dialCode': '+1', 'flag': '🇺🇸'},
    'EG': {'name': 'Egypt', 'dialCode': '+20', 'flag': '🇪🇬'},
  };

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    // Modified: Initialize with default country data
    _selectedCountryCode = _countries[widget.initialCountryCode ?? 'SA'];
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Country Code Picker
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: widget.borderColor ?? Color(0xFFDFDFDF),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.h),
            color: widget.fillColor ?? appTheme.whiteCustom,
          ),
          padding:
              widget.contentPadding ??
              EdgeInsets.symmetric(horizontal: 6.h, vertical: 4.h),
          // Modified: Replaced CountryCodePicker with simple DropdownButton
          child: DropdownButton<String>(
            value: _selectedCountryCode != null
                ? _countries.entries
                      .firstWhere(
                        (entry) => entry.value == _selectedCountryCode,
                      )
                      .key
                : widget.initialCountryCode ?? 'SA',
            onChanged: widget.enabled ?? true
                ? (String? countryKey) {
                    if (countryKey != null) {
                      setState(() {
                        _selectedCountryCode = _countries[countryKey];
                      });
                      if (widget.onCountryChanged != null &&
                          _selectedCountryCode != null) {
                        widget.onCountryChanged!(_selectedCountryCode!);
                      }
                    }
                  }
                : null,
            items: _countries.entries.map((entry) {
              return DropdownMenuItem<String>(
                value: entry.key,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      entry.value['flag'] ?? '',
                      style: TextStyle(fontSize: 16.h),
                    ),
                    SizedBox(width: 4.h),
                    Text(
                      entry.value['dialCode'] ?? '',
                      style: TextStyleHelper.instance.body14RegularCairo
                          .copyWith(
                            color: widget.textColor ?? Color(0xFF828282),
                            height: 1.93,
                          ),
                    ),
                  ],
                ),
              );
            }).toList(),
            underline: Container(),
            icon: Icon(Icons.arrow_drop_down, size: 16.h),
            isDense: true,
          ),
        ),

        SizedBox(width: 10.h),

        // Phone Number Input
        Expanded(
          child: TextFormField(
            controller: _controller,
            validator: widget.validator,
            enabled: widget.enabled ?? true,
            keyboardType: TextInputType.phone,
            style: TextStyleHelper.instance.body14RegularCairo.copyWith(
              color: widget.textColor ?? Color(0xFF828282),
              height: 1.36,
            ),
            decoration: InputDecoration(
              hintText: widget.placeholder ?? '5xxxxxxxx',
              hintStyle: TextStyleHelper.instance.body14RegularCairo.copyWith(
                color: widget.placeholderColor ?? Color(0xFF828282),
                height: 1.36,
              ),
              filled: true,
              fillColor: widget.fillColor ?? appTheme.whiteCustom,
              contentPadding:
                  widget.contentPadding ??
                  EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.h),
                borderSide: BorderSide(
                  color: widget.borderColor ?? Color(0xFFDFDFDF),
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.h),
                borderSide: BorderSide(
                  color: widget.borderColor ?? Color(0xFFDFDFDF),
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.h),
                borderSide: BorderSide(
                  color: widget.borderColor ?? Color(0xFFDFDFDF),
                  width: 1,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.h),
                borderSide: BorderSide(color: appTheme.redCustom, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.h),
                borderSide: BorderSide(color: appTheme.redCustom, width: 1),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Get the complete phone number with country code
  String getCompletePhoneNumber() {
    final countryCode = _selectedCountryCode?['dialCode'] ?? '+966';
    final phoneNumber = _controller.text;
    return '$countryCode$phoneNumber';
  }

  /// Get the selected country code
  // Modified: Changed return type to Map<String, String>
  Map<String, String>? getSelectedCountryCode() {
    return _selectedCountryCode;
  }

  /// Get the phone number without country code
  String getPhoneNumber() {
    return _controller.text;
  }
}
