import '../../../core/app_export.dart';

/// This class is used in the [ReportSubmissionScreen] screen.

// ignore_for_file: must_be_immutable
class ReportSubmissionModel extends Equatable {
  ReportSubmissionModel({
    this.selectedReportType,
    this.location,
    this.description,
    this.imagePath,
    this.preciseLocationSelected,
    this.id,
  }) {
    selectedReportType = selectedReportType ?? "";
    location = location ?? "";
    description = description ?? "";
    imagePath = imagePath ?? "";
    preciseLocationSelected = preciseLocationSelected ?? false;
    id = id ?? "";
  }

  String? selectedReportType;
  String? location;
  String? description;
  String? imagePath;
  bool? preciseLocationSelected;
  String? id;

  ReportSubmissionModel copyWith({
    String? selectedReportType,
    String? location,
    String? description,
    String? imagePath,
    bool? preciseLocationSelected,
    String? id,
  }) {
    return ReportSubmissionModel(
      selectedReportType: selectedReportType ?? this.selectedReportType,
      location: location ?? this.location,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
      preciseLocationSelected:
          preciseLocationSelected ?? this.preciseLocationSelected,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [
    selectedReportType,
    location,
    description,
    imagePath,
    preciseLocationSelected,
    id,
  ];
}
