part of 'website_confirmation_bloc.dart';

class WebsiteConfirmationState extends Equatable {
  final WebsiteConfirmationModel? websiteConfirmationModel;
  final bool isLoading;
  final bool isNavigateToGuidance;
  final bool isDeleted;

  WebsiteConfirmationState({
    this.websiteConfirmationModel,
    this.isLoading = false,
    this.isNavigateToGuidance = false,
    this.isDeleted = false,
  });

  @override
  List<Object?> get props => [
    websiteConfirmationModel,
    isLoading,
    isNavigateToGuidance,
    isDeleted,
  ];

  WebsiteConfirmationState copyWith({
    WebsiteConfirmationModel? websiteConfirmationModel,
    bool? isLoading,
    bool? isNavigateToGuidance,
    bool? isDeleted,
  }) {
    return WebsiteConfirmationState(
      websiteConfirmationModel:
          websiteConfirmationModel ?? this.websiteConfirmationModel,
      isLoading: isLoading ?? this.isLoading,
      isNavigateToGuidance: isNavigateToGuidance ?? this.isNavigateToGuidance,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }
}
