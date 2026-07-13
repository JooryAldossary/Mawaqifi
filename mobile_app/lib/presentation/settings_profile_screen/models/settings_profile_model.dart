import '../../../core/app_export.dart';

/// This class is used in the [SettingsProfileScreen] screen.

// ignore_for_file: must_be_immutable
class SettingsProfileModel extends Equatable {
  SettingsProfileModel({
    this.phoneNumber,
    this.fullName,
    this.selectedVehicleType,
    this.isNotificationEnabled,
    this.selectedLanguage,
    this.supportPhone,
    this.supportEmail,
    this.id,
  }) {
    phoneNumber = phoneNumber ?? "";
    fullName = fullName ?? "";
    selectedVehicleType = selectedVehicleType ?? "";
    isNotificationEnabled = isNotificationEnabled ?? false;
    selectedLanguage = selectedLanguage ?? "arabic";
    supportPhone = supportPhone ?? "+966 ## ### ####";
    supportEmail = supportEmail ?? "email@domain.com";
    id = id ?? "";
  }

  String? phoneNumber;
  String? fullName;
  String? selectedVehicleType;
  bool? isNotificationEnabled;
  String? selectedLanguage;
  String? supportPhone;
  String? supportEmail;
  String? id;

  SettingsProfileModel copyWith({
    String? phoneNumber,
    String? fullName,
    String? selectedVehicleType,
    bool? isNotificationEnabled,
    String? selectedLanguage,
    String? supportPhone,
    String? supportEmail,
    String? id,
  }) {
    return SettingsProfileModel(
      phoneNumber: phoneNumber ?? this.phoneNumber,
      fullName: fullName ?? this.fullName,
      selectedVehicleType: selectedVehicleType ?? this.selectedVehicleType,
      isNotificationEnabled:
          isNotificationEnabled ?? this.isNotificationEnabled,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      supportPhone: supportPhone ?? this.supportPhone,
      supportEmail: supportEmail ?? this.supportEmail,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [
    phoneNumber,
    fullName,
    selectedVehicleType,
    isNotificationEnabled,
    selectedLanguage,
    supportPhone,
    supportEmail,
    id,
  ];
}
