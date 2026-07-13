part of 'settings_profile_bloc.dart';

abstract class SettingsProfileEvent extends Equatable {
  SettingsProfileEvent();

  @override
  List<Object?> get props => [];
}

class SettingsProfileInitialEvent extends SettingsProfileEvent {}

class NotificationToggleEvent extends SettingsProfileEvent {
  final bool isEnabled;

  NotificationToggleEvent({required this.isEnabled});

  @override
  List<Object?> get props => [isEnabled];
}

class VehicleSelectionEvent extends SettingsProfileEvent {
  final String? selectedVehicle;

  VehicleSelectionEvent({required this.selectedVehicle});

  @override
  List<Object?> get props => [selectedVehicle];
}

class AddVehicleButtonPressedEvent extends SettingsProfileEvent {}

class LanguageSelectionEvent extends SettingsProfileEvent {
  final bool isArabic;

  LanguageSelectionEvent({required this.isArabic});

  @override
  List<Object?> get props => [isArabic];
}
