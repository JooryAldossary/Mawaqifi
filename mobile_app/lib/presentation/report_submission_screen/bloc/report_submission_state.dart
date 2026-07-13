part of 'report_submission_bloc.dart';

class ReportSubmissionState extends Equatable {
  final TextEditingController? locationController;
  final TextEditingController? descriptionController;
  final bool? isLoading;
  final bool? isSubmissionSuccess;
  final bool? hasError;
  final String? errorMessage;
  final String? capturedImagePath;
  final bool? showPermissionDialog;
  final ReportSubmissionModel? reportSubmissionModel;

  ReportSubmissionState({
    this.locationController,
    this.descriptionController,
    this.isLoading = false,
    this.isSubmissionSuccess = false,
    this.hasError = false,
    this.errorMessage,
    this.capturedImagePath,
    this.showPermissionDialog = false,
    this.reportSubmissionModel,
  });

  @override
  List<Object?> get props => [
    locationController,
    descriptionController,
    isLoading,
    isSubmissionSuccess,
    hasError,
    errorMessage,
    capturedImagePath,
    showPermissionDialog,
    reportSubmissionModel,
  ];

  ReportSubmissionState copyWith({
    TextEditingController? locationController,
    TextEditingController? descriptionController,
    bool? isLoading,
    bool? isSubmissionSuccess,
    bool? hasError,
    String? errorMessage,
    String? capturedImagePath,
    bool? showPermissionDialog,
    ReportSubmissionModel? reportSubmissionModel,
  }) {
    return ReportSubmissionState(
      locationController: locationController ?? this.locationController,
      descriptionController:
          descriptionController ?? this.descriptionController,
      isLoading: isLoading ?? this.isLoading,
      isSubmissionSuccess: isSubmissionSuccess ?? this.isSubmissionSuccess,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
      capturedImagePath: capturedImagePath ?? this.capturedImagePath,
      showPermissionDialog: showPermissionDialog ?? this.showPermissionDialog,
      reportSubmissionModel:
          reportSubmissionModel ?? this.reportSubmissionModel,
    );
  }
}
