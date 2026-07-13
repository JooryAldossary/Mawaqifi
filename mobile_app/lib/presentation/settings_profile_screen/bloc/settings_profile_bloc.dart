import 'package:flutter/material.dart';
import '../models/settings_profile_model.dart';
import '../../../core/app_export.dart';

part 'settings_profile_event.dart';
part 'settings_profile_state.dart';

class SettingsProfileBloc
    extends Bloc<SettingsProfileEvent, SettingsProfileState> {
  SettingsProfileBloc(SettingsProfileState initialState) : super(initialState) {
    on<SettingsProfileInitialEvent>(_onInitialize);
    on<NotificationToggleEvent>(_onNotificationToggle);
    on<VehicleSelectionEvent>(_onVehicleSelection);
    on<AddVehicleButtonPressedEvent>(_onAddVehicleButtonPressed);
    on<LanguageSelectionEvent>(_onLanguageSelection);
  }

  _onInitialize(
    SettingsProfileInitialEvent event,
    Emitter<SettingsProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        phoneController: TextEditingController(),
        nameController: TextEditingController(),
        isNotificationEnabled: false,
        selectedVehicle: null,
        isArabicSelected: true,
        vehicleDropdownItems: [
          DropdownMenuItem(value: 'toyota', child: Text('تويوتا')),
          DropdownMenuItem(value: 'honda', child: Text('هوندا')),
          DropdownMenuItem(value: 'nissan', child: Text('نيسان')),
          DropdownMenuItem(value: 'hyundai', child: Text('هيونداي')),
          DropdownMenuItem(value: 'kia', child: Text('كيا')),
        ],
      ),
    );
  }

  _onNotificationToggle(
    NotificationToggleEvent event,
    Emitter<SettingsProfileState> emit,
  ) async {
    emit(state.copyWith(isNotificationEnabled: event.isEnabled));
  }

  _onVehicleSelection(
    VehicleSelectionEvent event,
    Emitter<SettingsProfileState> emit,
  ) async {
    emit(state.copyWith(selectedVehicle: event.selectedVehicle));
  }

  _onAddVehicleButtonPressed(
    AddVehicleButtonPressedEvent event,
    Emitter<SettingsProfileState> emit,
  ) async {
    emit(state.copyWith(isNavigatingToAddVehicle: true));

    // Reset navigation flag
    emit(state.copyWith(isNavigatingToAddVehicle: false));
  }

  _onLanguageSelection(
    LanguageSelectionEvent event,
    Emitter<SettingsProfileState> emit,
  ) async {
    emit(state.copyWith(isArabicSelected: event.isArabic));
  }
}
