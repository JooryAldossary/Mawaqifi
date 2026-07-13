import '../../../core/app_export.dart';

/// This class is used in the [add_vehicle_screen] screen.

// ignore_for_file: must_be_immutable
class AddVehicleModel extends Equatable {
  AddVehicleModel({
    this.vehicleName,
    this.vehicleType,
    this.licensePlateNumber,
    this.licensePlateLetters,
    this.isVehicleAdded,
    this.id,
  }) {
    vehicleName = vehicleName ?? "";
    vehicleType = vehicleType ?? "";
    licensePlateNumber = licensePlateNumber ?? "";
    licensePlateLetters = licensePlateLetters ?? "";
    isVehicleAdded = isVehicleAdded ?? false;
    id = id ?? "";
  }

  String? vehicleName;
  String? vehicleType;
  String? licensePlateNumber;
  String? licensePlateLetters;
  bool? isVehicleAdded;
  String? id;

  AddVehicleModel copyWith({
    String? vehicleName,
    String? vehicleType,
    String? licensePlateNumber,
    String? licensePlateLetters,
    bool? isVehicleAdded,
    String? id,
  }) {
    return AddVehicleModel(
      vehicleName: vehicleName ?? this.vehicleName,
      vehicleType: vehicleType ?? this.vehicleType,
      licensePlateNumber: licensePlateNumber ?? this.licensePlateNumber,
      licensePlateLetters: licensePlateLetters ?? this.licensePlateLetters,
      isVehicleAdded: isVehicleAdded ?? this.isVehicleAdded,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [
    vehicleName,
    vehicleType,
    licensePlateNumber,
    licensePlateLetters,
    isVehicleAdded,
    id,
  ];
}
