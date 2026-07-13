import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import './bloc/jewelry_store_map_bloc.dart';
import './models/jewelry_store_map_model.dart';
import './models/store_item_model.dart';
import './widgets/quick_delivery_card_widget.dart';
import './widgets/store_info_card_widget.dart';

class JewelryStoreMapScreen extends StatelessWidget {
  JewelryStoreMapScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<JewelryStoreMapBloc>(
      create: (context) => JewelryStoreMapBloc(
        JewelryStoreMapState(jewelryStoreMapModel: JewelryStoreMapModel()),
      )..add(JewelryStoreMapInitialEvent()),
      child: JewelryStoreMapScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.white_A700,
      body: BlocConsumer<JewelryStoreMapBloc, JewelryStoreMapState>(
        listener: (context, state) {
          // Handle navigation and side effects here
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              children: [
                _buildMapHeaderSection(context, state),
                _buildStatsSection(context, state),
                _buildDividerLine(),
                _buildInfoSection(context),
                _buildQuickDeliverySection(context, state),
                _buildTrafficWarningSection(context, state),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMapHeaderSection(
    BuildContext context,
    JewelryStoreMapState state,
  ) {
    return Container(
      width: double.infinity,
      height: 220.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgImage45,
            width: double.infinity,
            height: 218.h,
          ),
          Column(
            children: [
              SizedBox(height: 47.h),
              _buildBackButton(context),
              SizedBox(height: 6.h),
              _buildStoreInfoOverlay(context),
              SizedBox(height: 8.h),
              _buildPredictionServiceButton(context),
              Spacer(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(left: 40.h),
        child: GestureDetector(
          onTap: () => _onBackPressed(context),
          child: CustomImageView(
            imagePath: ImageConstant.imgIconBlack900,
            width: 16.h,
            height: 20.h,
          ),
        ),
      ),
    );
  }

  Widget _buildStoreInfoOverlay(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 20.h),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Text(
              "مجوهرات خالد",
              style: TextStyleHelper.instance.title18BoldCairo,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 28.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "شارع الأمير بندر، الخبر الشمالية",
                  style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                    color: appTheme.black_900,
                  ),
                ),
                SizedBox(width: 6.h),
                CustomImageView(
                  imagePath: ImageConstant.imgIconBlack90016x16,
                  width: 16.h,
                  height: 16.h,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPredictionServiceButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 20.h, left: 20.h),
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.white_A700,
          border: Border.all(color: appTheme.black_900),
          borderRadius: BorderRadius.circular(10.h),
          boxShadow: [
            BoxShadow(
              color: appTheme.color3F0000,
              offset: Offset(0, 4.h),
              blurRadius: 4.h,
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 4.h),
        child: Text(
          "خـدمـة الـتـنـبـؤ بـأوقـات الـذروة",
          style: TextStyleHelper.instance.body13RegularCairo,
        ),
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context, JewelryStoreMapState state) {
    return Padding(
      padding: EdgeInsets.only(top: 10.h, left: 32.h, right: 32.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStatItem(
            ImageConstant.imgImage27,
            "850/900",
            appTheme.blue_gray_700,
          ),
          _buildStatItem(
            ImageConstant.imgIconBlueA700,
            "15 km",
            appTheme.blue_gray_700_01,
          ),
          _buildStatItem(
            ImageConstant.imgIconPurpleA20024x24,
            "20",
            appTheme.blue_gray_700,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String iconPath, String value, Color textColor) {
    return Column(
      children: [
        CustomImageView(imagePath: iconPath, width: 28.h, height: 28.h),
        Text(value, style: TextStyleHelper.instance.body15RegularCairo),
      ],
    );
  }

  Widget _buildDividerLine() {
    return Container(
      margin: EdgeInsets.only(top: 6.h),
      width: double.infinity,
      height: 1.h,
      color: appTheme.gray_400_01,
    );
  }

  Widget _buildInfoSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 12.h, left: 38.h, right: 30.h),
      child: Row(
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgError,
            width: 12.h,
            height: 12.h,
          ),
          SizedBox(width: 6.h),
          Expanded(
            child: Text(
              "يمكنك استخدام ميزة (ابحث عن موقفك) لحفظ مكان موقفك عند الوصول إليه",
              textAlign: TextAlign.right,
              style: TextStyleHelper.instance.label10RegularCairo.copyWith(
                color: appTheme.blue_gray_700_01,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickDeliverySection(
    BuildContext context,
    JewelryStoreMapState state,
  ) {
    return Padding(
      padding: EdgeInsets.only(top: 12.h, left: 20.h, right: 20.h),
      child: Column(
        spacing: 16.h,
        children: [
          QuickDeliveryCardWidget(
            quickDeliveryModel:
                state.jewelryStoreMapModel?.quickDeliveryItems?[0] ??
                QuickDeliveryModel(),
            onMapTap: () => _onMapTapped(context),
            onButtonTap: () => _onQuickDeliveryButtonTapped(context),
          ),
          QuickDeliveryCardWidget(
            quickDeliveryModel:
                state.jewelryStoreMapModel?.quickDeliveryItems?[1] ??
                QuickDeliveryModel(),
            onMapTap: () => _onMapTapped(context),
            onButtonTap: () => _onQuickDeliveryButtonTapped(context),
          ),
        ],
      ),
    );
  }

  Widget _buildTrafficWarningSection(
    BuildContext context,
    JewelryStoreMapState state,
  ) {
    return Container(
      margin: EdgeInsets.only(top: 20.h, left: 20.h, right: 20.h, bottom: 24.h),
      decoration: BoxDecoration(
        color: appTheme.yellow_50_01,
        border: Border.all(color: appTheme.orange_100),
        borderRadius: BorderRadius.circular(14.h),
      ),
      padding: EdgeInsets.all(16.h),
      child: Column(
        spacing: 18.h,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _buildWarningHeader(context),
          _buildStoresList(context, state),
        ],
      ),
    );
  }

  Widget _buildWarningHeader(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: EdgeInsets.only(right: 18.h),
            child: Text(
              "تنبيه بازدحام مرتفع",
              style: TextStyleHelper.instance.title18BoldCairo.copyWith(
                color: appTheme.red_900,
              ),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: 2.h,
          children: [
            CustomImageView(
              imagePath: ImageConstant.imgIconDeepOrangeA400,
              width: 20.h,
              height: 20.h,
            ),
            Padding(
              padding: EdgeInsets.only(right: 4.h),
              child: Text(
                "هذه الوجهة مزدحمة جدًا. جرّب هذه البدائل القريبة:",
                textAlign: TextAlign.right,
                style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                  color: appTheme.deep_orange_900_01,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStoresList(BuildContext context, JewelryStoreMapState state) {
    return Column(
      spacing: 8.h,
      children: (state.jewelryStoreMapModel?.storeItems ?? []).map((store) {
        return StoreInfoCardWidget(
          storeModel: store,
          onTap: () => _onStoreCardTapped(context, store),
        );
      }).toList(),
    );
  }

  void _onBackPressed(BuildContext context) {
    NavigatorService.goBack();
  }

  void _onMapTapped(BuildContext context) {
    context.read<JewelryStoreMapBloc>().add(MapTappedEvent());
  }

  void _onQuickDeliveryButtonTapped(BuildContext context) {
    context.read<JewelryStoreMapBloc>().add(QuickDeliveryButtonTappedEvent());
  }

  void _onStoreCardTapped(BuildContext context, StoreItemModel store) {
    context.read<JewelryStoreMapBloc>().add(StoreCardTappedEvent(store: store));
  }
}
