import '../../../core/app_export.dart';
import './store_item_model.dart';

/// This class is used in the [jewelry_store_map_screen] screen.

// ignore_for_file: must_be_immutable
class JewelryStoreMapModel extends Equatable {
  JewelryStoreMapModel({
    this.storeTitle,
    this.storeSubtitle,
    this.statsValue1,
    this.statsValue2,
    this.statsValue3,
    this.quickDeliveryItems,
    this.storeItems,
  }) {
    storeTitle = storeTitle ?? "مجوهرات خالد";
    storeSubtitle = storeSubtitle ?? "شارع الأمير بندر، الخبر الشمالية";
    statsValue1 = statsValue1 ?? "850/900";
    statsValue2 = statsValue2 ?? "15 km";
    statsValue3 = statsValue3 ?? "20";
    quickDeliveryItems = quickDeliveryItems ?? [];
    storeItems = storeItems ?? [];
  }

  String? storeTitle;
  String? storeSubtitle;
  String? statsValue1;
  String? statsValue2;
  String? statsValue3;
  List<QuickDeliveryModel>? quickDeliveryItems;
  List<StoreItemModel>? storeItems;

  JewelryStoreMapModel copyWith({
    String? storeTitle,
    String? storeSubtitle,
    String? statsValue1,
    String? statsValue2,
    String? statsValue3,
    List<QuickDeliveryModel>? quickDeliveryItems,
    List<StoreItemModel>? storeItems,
  }) {
    return JewelryStoreMapModel(
      storeTitle: storeTitle ?? this.storeTitle,
      storeSubtitle: storeSubtitle ?? this.storeSubtitle,
      statsValue1: statsValue1 ?? this.statsValue1,
      statsValue2: statsValue2 ?? this.statsValue2,
      statsValue3: statsValue3 ?? this.statsValue3,
      quickDeliveryItems: quickDeliveryItems ?? this.quickDeliveryItems,
      storeItems: storeItems ?? this.storeItems,
    );
  }

  @override
  List<Object?> get props => [
    storeTitle,
    storeSubtitle,
    statsValue1,
    statsValue2,
    statsValue3,
    quickDeliveryItems,
    storeItems,
  ];
}

class QuickDeliveryModel extends Equatable {
  QuickDeliveryModel({
    this.title,
    this.subtitle,
    this.mapImagePath,
    this.buttonText,
    this.isSpecialNeeds,
  }) {
    title = title ?? "";
    subtitle = subtitle ?? "";
    mapImagePath = mapImagePath ?? ImageConstant.imgImage55;
    buttonText = buttonText ?? "اضـغـط عـلـى الـخـريـطـة";
    isSpecialNeeds = isSpecialNeeds ?? false;
  }

  String? title;
  String? subtitle;
  String? mapImagePath;
  String? buttonText;
  bool? isSpecialNeeds;

  QuickDeliveryModel copyWith({
    String? title,
    String? subtitle,
    String? mapImagePath,
    String? buttonText,
    bool? isSpecialNeeds,
  }) {
    return QuickDeliveryModel(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      mapImagePath: mapImagePath ?? this.mapImagePath,
      buttonText: buttonText ?? this.buttonText,
      isSpecialNeeds: isSpecialNeeds ?? this.isSpecialNeeds,
    );
  }

  @override
  List<Object?> get props => [
    title,
    subtitle,
    mapImagePath,
    buttonText,
    isSpecialNeeds,
  ];
}
