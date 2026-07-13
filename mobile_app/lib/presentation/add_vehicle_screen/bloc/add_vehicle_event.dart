part of 'add_vehicle_bloc.dart';

abstract class AddVehicleEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddVehicleInitialEvent extends AddVehicleEvent {}

class AddVehicleSubmitEvent extends AddVehicleEvent {}

class AddVehicleResetEvent extends AddVehicleEvent {}

class AddVehicleNameChangedEvent extends AddVehicleEvent {
  final String vehicleName;

  AddVehicleNameChangedEvent({required this.vehicleName});

  @override
  List<Object?> get props => [vehicleName];
}

class AddVehicleTypeChangedEvent extends AddVehicleEvent {
  final String vehicleType;

  AddVehicleTypeChangedEvent({required this.vehicleType});

  @override
  List<Object?> get props => [vehicleType];
}
