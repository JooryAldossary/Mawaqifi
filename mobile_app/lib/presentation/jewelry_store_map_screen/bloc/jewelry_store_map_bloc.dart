import '../../../core/app_export.dart';
import '../models/jewelry_store_map_model.dart';
import '../models/store_item_model.dart';

part 'jewelry_store_map_event.dart';
part 'jewelry_store_map_state.dart';

class JewelryStoreMapBloc
    extends Bloc<JewelryStoreMapEvent, JewelryStoreMapState> {
  JewelryStoreMapBloc(JewelryStoreMapState initialState) : super(initialState) {
    on<JewelryStoreMapInitialEvent>(_onInitialize);
    on<MapTappedEvent>(_onMapTapped);
    on<QuickDeliveryButtonTappedEvent>(_onQuickDeliveryButtonTapped);
    on<StoreCardTappedEvent>(_onStoreCardTapped);
  }

  _onInitialize(
    JewelryStoreMapInitialEvent event,
    Emitter<JewelryStoreMapState> emit,
  ) async {
    emit(
      state.copyWith(
        jewelryStoreMapModel: JewelryStoreMapModel().copyWith(
          quickDeliveryItems: [
            QuickDeliveryModel(
              title: "توصية الزيارة السريعة",
              subtitle: "ذوي احتياجات خاصة",
              mapImagePath: ImageConstant.imgImage55,
              buttonText: "اضـغـط عـلـى الـخـريـطـة",
            ),
            QuickDeliveryModel(
              title: "الاطلاع على المواقف الأخرى",
              subtitle: "ذوي احتياجات خاصة",
              mapImagePath: ImageConstant.imgImage55,
              buttonText: "اضـغـط عـلـى الـخـريـطـة",
            ),
          ],
          storeItems: [
            StoreItemModel(
              storeName: "اليافعي جمان للذهب والمجوهرات",
              storeAddress: "الخامس، شارع الأمير بندر، الخبر الشمالية",
            ),
            StoreItemModel(
              storeName: "مجوهرات الغنيم",
              storeAddress: "شارع الأمير بندر، الخبر الشمالية",
            ),
            StoreItemModel(
              storeName: "مجوهرات نص كيلو",
              storeAddress: "التاسع، شارع السويكت، الخبر",
            ),
          ],
        ),
      ),
    );
  }

  _onMapTapped(MapTappedEvent event, Emitter<JewelryStoreMapState> emit) async {
    // Handle map tap functionality
    print("Map tapped - Navigate to detailed map view");
  }

  _onQuickDeliveryButtonTapped(
    QuickDeliveryButtonTappedEvent event,
    Emitter<JewelryStoreMapState> emit,
  ) async {
    // Handle quick delivery button tap
    print("Quick delivery button tapped");
  }

  _onStoreCardTapped(
    StoreCardTappedEvent event,
    Emitter<JewelryStoreMapState> emit,
  ) async {
    // Handle store card tap - navigate to store details
    print("Store card tapped: ${event.store?.storeName}");
  }
}
