import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/report_submission_model.dart';
import '../../../core/app_export.dart';

part 'report_submission_event.dart';
part 'report_submission_state.dart';

class ReportSubmissionBloc
    extends Bloc<ReportSubmissionEvent, ReportSubmissionState> {
  ReportSubmissionBloc(ReportSubmissionState initialState)
    : super(initialState) {
    on<ReportSubmissionInitialEvent>(_onInitialize);
    on<ReportTypeChangedEvent>(_onReportTypeChanged);
    on<AddPhotoTappedEvent>(_onAddPhotoTapped);
    on<TakePhotoTappedEvent>(_onTakePhotoTapped);
    on<PreciseLocationTappedEvent>(_onPreciseLocationTapped);
    on<SubmitReportEvent>(_onSubmitReport);
  }

  _onInitialize(
    ReportSubmissionInitialEvent event,
    Emitter<ReportSubmissionState> emit,
  ) async {
    emit(
      state.copyWith(
        locationController: TextEditingController(),
        descriptionController: TextEditingController(),
        isLoading: false,
      ),
    );
  }

  _onReportTypeChanged(
    ReportTypeChangedEvent event,
    Emitter<ReportSubmissionState> emit,
  ) async {
    emit(
      state.copyWith(
        reportSubmissionModel: state.reportSubmissionModel?.copyWith(
          selectedReportType: event.reportType,
        ),
      ),
    );
  }

  _onAddPhotoTapped(
    AddPhotoTappedEvent event,
    Emitter<ReportSubmissionState> emit,
  ) async {
    await _handleCameraPermission(emit);
  }

  _onTakePhotoTapped(
    TakePhotoTappedEvent event,
    Emitter<ReportSubmissionState> emit,
  ) async {
    await _handleCameraPermission(emit);
  }

  _onPreciseLocationTapped(
    PreciseLocationTappedEvent event,
    Emitter<ReportSubmissionState> emit,
  ) async {
    // Handle precise location functionality
    emit(
      state.copyWith(
        reportSubmissionModel: state.reportSubmissionModel?.copyWith(
          preciseLocationSelected: true,
        ),
      ),
    );
  }

  _onSubmitReport(
    SubmitReportEvent event,
    Emitter<ReportSubmissionState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    try {
      // Validate required fields
      if (state.reportSubmissionModel?.selectedReportType?.isEmpty ?? true) {
        emit(
          state.copyWith(
            isLoading: false,
            hasError: true,
            errorMessage: 'يرجى اختيار نوع البلاغ',
          ),
        );
        return;
      }

      if (state.locationController?.text.isEmpty ?? true) {
        emit(
          state.copyWith(
            isLoading: false,
            hasError: true,
            errorMessage: 'يرجى إدخال الموقع',
          ),
        );
        return;
      }

      if (state.descriptionController?.text.isEmpty ?? true) {
        emit(
          state.copyWith(
            isLoading: false,
            hasError: true,
            errorMessage: 'يرجى إدخال وصف المخالفة',
          ),
        );
        return;
      }

      // Simulate API call
      await Future.delayed(Duration(seconds: 2));

      // Clear form after successful submission
      state.locationController?.clear();
      state.descriptionController?.clear();

      emit(
        state.copyWith(
          isLoading: false,
          isSubmissionSuccess: true,
          reportSubmissionModel: ReportSubmissionModel(),
          capturedImagePath: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: 'حدث خطأ أثناء تقديم التقرير',
        ),
      );
    }
  }

  Future<void> _handleCameraPermission(
    Emitter<ReportSubmissionState> emit,
  ) async {
    final status = await Permission.camera.request();

    if (status.isGranted) {
      await _initializeCamera(emit);
    } else if (status.isDenied) {
      emit(state.copyWith(showPermissionDialog: true));
    } else if (status.isPermanentlyDenied) {
      emit(state.copyWith(showPermissionDialog: true));
    }
  }

  Future<void> _initializeCamera(Emitter<ReportSubmissionState> emit) async {
    try {
      final cameras = await availableCameras();
      if (cameras.isNotEmpty) {
        final camera = cameras.first;
        final controller = CameraController(
          camera,
          ResolutionPreset.medium,
          enableAudio: false,
        );

        await controller.initialize();

        // Take picture immediately
        final image = await controller.takePicture();
        await controller.dispose();

        emit(
          state.copyWith(
            capturedImagePath: image.path,
            reportSubmissionModel: state.reportSubmissionModel?.copyWith(
              imagePath: image.path,
            ),
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          hasError: true,
          errorMessage: 'حدث خطأ أثناء التقاط الصورة',
        ),
      );
    }
  }
}
