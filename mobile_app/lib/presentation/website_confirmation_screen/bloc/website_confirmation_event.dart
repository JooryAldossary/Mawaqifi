part of 'website_confirmation_bloc.dart';

abstract class WebsiteConfirmationEvent extends Equatable {
  WebsiteConfirmationEvent();

  @override
  List<Object?> get props => [];
}

class WebsiteConfirmationInitialEvent extends WebsiteConfirmationEvent {}

class GuidanceTappedEvent extends WebsiteConfirmationEvent {}

class DeleteParkingTappedEvent extends WebsiteConfirmationEvent {}
