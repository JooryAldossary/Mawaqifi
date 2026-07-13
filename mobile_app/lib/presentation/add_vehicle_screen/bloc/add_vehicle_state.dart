part of 'add_vehicle_bloc.dart';

class AddVehicleState extends Equatable {
  final TextEditingController? vehicleNameController;
  final TextEditingController? vehicleTypeController;
  final bool? isLoading;
  final bool? isSuccess;
  final bool? hasError;
  final AddVehicleModel? addVehicleModel;

  AddVehicleState({
    this.vehicleNameController,
    this.vehicleTypeController,
    this.isLoading,
    this.isSuccess,
    this.hasError,
    this.addVehicleModel,
  });

  @override
  List<Object?> get props => [
    vehicleNameController,
    vehicleTypeController,
    isLoading,
    isSuccess,
    hasError,
    addVehicleModel,
  ];

  AddVehicleState copyWith({
    TextEditingController? vehicleNameController,
    TextEditingController? vehicleTypeController,
    bool? isLoading,
    bool? isSuccess,
    bool? hasError,
    AddVehicleModel? addVehicleModel,
  }) {
    return AddVehicleState(
      vehicleNameController:
          vehicleNameController ?? this.vehicleNameController,
      vehicleTypeController:
          vehicleTypeController ?? this.vehicleTypeController,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      hasError: hasError ?? this.hasError,
      addVehicleModel: addVehicleModel ?? this.addVehicleModel,
    );
  }
}
