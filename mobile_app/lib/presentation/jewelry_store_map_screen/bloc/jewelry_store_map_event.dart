part of 'jewelry_store_map_bloc.dart';

abstract class JewelryStoreMapEvent extends Equatable {
  JewelryStoreMapEvent();

  @override
  List<Object?> get props => [];
}

class JewelryStoreMapInitialEvent extends JewelryStoreMapEvent {}

class MapTappedEvent extends JewelryStoreMapEvent {}

class QuickDeliveryButtonTappedEvent extends JewelryStoreMapEvent {}

class StoreCardTappedEvent extends JewelryStoreMapEvent {
  final StoreItemModel? store;

  StoreCardTappedEvent({this.store});

  @override
  List<Object?> get props => [store];
}
