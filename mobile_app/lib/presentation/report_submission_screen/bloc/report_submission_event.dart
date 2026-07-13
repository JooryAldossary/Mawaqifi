part of 'report_submission_bloc.dart';

abstract class ReportSubmissionEvent extends Equatable {
  ReportSubmissionEvent();

  @override
  List<Object?> get props => [];
}

class ReportSubmissionInitialEvent extends ReportSubmissionEvent {}

class ReportTypeChangedEvent extends ReportSubmissionEvent {
  final String reportType;

  ReportTypeChangedEvent({required this.reportType});

  @override
  List<Object?> get props => [reportType];
}

class AddPhotoTappedEvent extends ReportSubmissionEvent {}

class TakePhotoTappedEvent extends ReportSubmissionEvent {}

class PreciseLocationTappedEvent extends ReportSubmissionEvent {}

class SubmitReportEvent extends ReportSubmissionEvent {}
