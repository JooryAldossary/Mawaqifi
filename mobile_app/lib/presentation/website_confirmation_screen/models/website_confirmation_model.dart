import '../../../core/app_export.dart';

/// This class is used in the [WebsiteConfirmationScreen] screen.

// ignore_for_file: must_be_immutable
class WebsiteConfirmationModel extends Equatable {
  WebsiteConfirmationModel({
    this.destination,
    this.parkingType,
    this.parkingTime,
    this.fees,
    this.isConfirmed,
    this.id,
  }) {
    destination = destination ?? '';
    parkingType = parkingType ?? '';
    parkingTime = parkingTime ?? '';
    fees = fees ?? '';
    isConfirmed = isConfirmed ?? true;
    id = id ?? '';
  }

  String? destination;
  String? parkingType;
  String? parkingTime;
  String? fees;
  bool? isConfirmed;
  String? id;

  WebsiteConfirmationModel copyWith({
    String? destination,
    String? parkingType,
    String? parkingTime,
    String? fees,
    bool? isConfirmed,
    String? id,
  }) {
    return WebsiteConfirmationModel(
      destination: destination ?? this.destination,
      parkingType: parkingType ?? this.parkingType,
      parkingTime: parkingTime ?? this.parkingTime,
      fees: fees ?? this.fees,
      isConfirmed: isConfirmed ?? this.isConfirmed,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [
    destination,
    parkingType,
    parkingTime,
    fees,
    isConfirmed,
    id,
  ];
}
