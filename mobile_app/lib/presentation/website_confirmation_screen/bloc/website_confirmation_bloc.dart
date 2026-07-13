import '../models/website_confirmation_model.dart';
import '../../../core/app_export.dart';

part 'website_confirmation_event.dart';
part 'website_confirmation_state.dart';

class WebsiteConfirmationBloc
    extends Bloc<WebsiteConfirmationEvent, WebsiteConfirmationState> {
  WebsiteConfirmationBloc(WebsiteConfirmationState initialState)
    : super(initialState) {
    on<WebsiteConfirmationInitialEvent>(_onInitialize);
    on<GuidanceTappedEvent>(_onGuidanceTapped);
    on<DeleteParkingTappedEvent>(_onDeleteParkingTapped);
  }

  _onInitialize(
    WebsiteConfirmationInitialEvent event,
    Emitter<WebsiteConfirmationState> emit,
  ) async {
    emit(
      state.copyWith(
        websiteConfirmationModel: WebsiteConfirmationModel(
          destination: 'مول الرياض',
          parkingType: 'موقف مدفوع',
          parkingTime: '3 ساعات',
          fees: '15 ريال',
        ),
        isLoading: false,
      ),
    );
  }

  _onGuidanceTapped(
    GuidanceTappedEvent event,
    Emitter<WebsiteConfirmationState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    // Simulate navigation to car location
    await Future.delayed(Duration(seconds: 1));

    emit(state.copyWith(isLoading: false, isNavigateToGuidance: true));

    // Reset navigation flag
    emit(state.copyWith(isNavigateToGuidance: false));
  }

  _onDeleteParkingTapped(
    DeleteParkingTappedEvent event,
    Emitter<WebsiteConfirmationState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    // Simulate delete operation
    await Future.delayed(Duration(seconds: 1));

    emit(
      state.copyWith(
        isLoading: false,
        isDeleted: true,
        websiteConfirmationModel: state.websiteConfirmationModel?.copyWith(
          destination: '',
          parkingType: '',
          parkingTime: '',
          fees: '',
        ),
      ),
    );

    // Reset deletion flag
    emit(state.copyWith(isDeleted: false));
  }
}
