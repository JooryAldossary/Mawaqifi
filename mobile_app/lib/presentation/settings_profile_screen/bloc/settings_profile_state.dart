part of 'settings_profile_bloc.dart';

class SettingsProfileState extends Equatable {
  final TextEditingController? phoneController;
  final TextEditingController? nameController;
  final bool? isNotificationEnabled;
  final String? selectedVehicle;
  final List<DropdownMenuItem<String>>? vehicleDropdownItems;
  final bool? isArabicSelected;
  final bool? isNavigatingToAddVehicle;
  final SettingsProfileModel? settingsProfileModel;

  SettingsProfileState({
    this.phoneController,
    this.nameController,
    this.isNotificationEnabled,
    this.selectedVehicle,
    this.vehicleDropdownItems,
    this.isArabicSelected,
    this.isNavigatingToAddVehicle,
    this.settingsProfileModel,
  });

  @override
  List<Object?> get props => [
    phoneController,
    nameController,
    isNotificationEnabled,
    selectedVehicle,
    vehicleDropdownItems,
    isArabicSelected,
    isNavigatingToAddVehicle,
    settingsProfileModel,
  ];

  SettingsProfileState copyWith({
    TextEditingController? phoneController,
    TextEditingController? nameController,
    bool? isNotificationEnabled,
    String? selectedVehicle,
    List<DropdownMenuItem<String>>? vehicleDropdownItems,
    bool? isArabicSelected,
    bool? isNavigatingToAddVehicle,
    SettingsProfileModel? settingsProfileModel,
  }) {
    return SettingsProfileState(
      phoneController: phoneController ?? this.phoneController,
      nameController: nameController ?? this.nameController,
      isNotificationEnabled:
          isNotificationEnabled ?? this.isNotificationEnabled,
      selectedVehicle: selectedVehicle ?? this.selectedVehicle,
      vehicleDropdownItems: vehicleDropdownItems ?? this.vehicleDropdownItems,
      isArabicSelected: isArabicSelected ?? this.isArabicSelected,
      isNavigatingToAddVehicle:
          isNavigatingToAddVehicle ?? this.isNavigatingToAddVehicle,
      settingsProfileModel: settingsProfileModel ?? this.settingsProfileModel,
    );
  }
}
