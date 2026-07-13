part of 'jewelry_store_map_bloc.dart';

class JewelryStoreMapState extends Equatable {
  final JewelryStoreMapModel? jewelryStoreMapModel;

  JewelryStoreMapState({this.jewelryStoreMapModel});

  @override
  List<Object?> get props => [jewelryStoreMapModel];

  JewelryStoreMapState copyWith({JewelryStoreMapModel? jewelryStoreMapModel}) {
    return JewelryStoreMapState(
      jewelryStoreMapModel: jewelryStoreMapModel ?? this.jewelryStoreMapModel,
    );
  }
}
