import '../../../core/app_export.dart';

/// This class defines the store item model.

// ignore_for_file: must_be_immutable
class StoreItemModel extends Equatable {
  StoreItemModel({this.storeName, this.storeAddress, this.id}) {
    storeName = storeName ?? "";
    storeAddress = storeAddress ?? "";
    id = id ?? "";
  }

  String? storeName;
  String? storeAddress;
  String? id;

  StoreItemModel copyWith({
    String? storeName,
    String? storeAddress,
    String? id,
  }) {
    return StoreItemModel(
      storeName: storeName ?? this.storeName,
      storeAddress: storeAddress ?? this.storeAddress,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [storeName, storeAddress, id];
}
