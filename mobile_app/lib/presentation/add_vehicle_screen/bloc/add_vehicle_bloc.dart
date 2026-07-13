import 'package:flutter/material.dart';

import '../models/add_vehicle_model.dart';

import '../../../core/app_export.dart';

part 'add_vehicle_event.dart';
part 'add_vehicle_state.dart';

class AddVehicleBloc extends Bloc<AddVehicleEvent, AddVehicleState> {
  AddVehicleBloc(AddVehicleState initialState) : super(initialState) {
    on<AddVehicleInitialEvent>(_onInitialize);
    on<AddVehicleSubmitEvent>(_onSubmitVehicle);
    on<AddVehicleResetEvent>(_onResetForm);
  }

  _onInitialize(
    AddVehicleInitialEvent event,
    Emitter<AddVehicleState> emit,
  ) async {
    emit(
      state.copyWith(
        vehicleNameController: TextEditingController(),
        vehicleTypeController: TextEditingController(),
        isLoading: false,
        isSuccess: false,
        hasError: false,
      ),
    );
  }

  _onSubmitVehicle(
    AddVehicleSubmitEvent event,
    Emitter<AddVehicleState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true, hasError: false));

      // Simulate API call delay
      await Future.delayed(Duration(seconds: 2));

      // Get vehicle data from controllers
      String vehicleName = state.vehicleNameController?.text ?? '';
      String vehicleType = state.vehicleTypeController?.text ?? '';

      // Validate data
      if (vehicleName.isEmpty || vehicleType.isEmpty) {
        emit(state.copyWith(isLoading: false, hasError: true));
        return;
      }

      // Update model with new data
      AddVehicleModel updatedModel = state.addVehicleModel!.copyWith(
        vehicleName: vehicleName,
        vehicleType: vehicleType,
        isVehicleAdded: true,
      );

      // Clear form after successful submission
      state.vehicleNameController?.clear();
      state.vehicleTypeController?.clear();

      emit(
        state.copyWith(
          addVehicleModel: updatedModel,
          isLoading: false,
          isSuccess: true,
          hasError: false,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, hasError: true, isSuccess: false));
    }
  }

  _onResetForm(
    AddVehicleResetEvent event,
    Emitter<AddVehicleState> emit,
  ) async {
    state.vehicleNameController?.clear();
    state.vehicleTypeController?.clear();

    emit(
      state.copyWith(
        addVehicleModel: AddVehicleModel(),
        isLoading: false,
        isSuccess: false,
        hasError: false,
      ),
    );
  }

  @override
  Future<void> close() {
    state.vehicleNameController?.dispose();
    state.vehicleTypeController?.dispose();
    return super.close();
  }
}
