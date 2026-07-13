import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_image_view.dart';
import '../../../widgets/custom_overlay_card.dart';
import '../models/jewelry_store_map_model.dart';

class QuickDeliveryCardWidget extends StatelessWidget {
  final QuickDeliveryModel quickDeliveryModel;
  final VoidCallback? onMapTap;
  final VoidCallback? onButtonTap;

  QuickDeliveryCardWidget({
    Key? key,
    required this.quickDeliveryModel,
    this.onMapTap,
    this.onButtonTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: appTheme.gray_100,
        border: Border.all(color: appTheme.blue_100),
        borderRadius: BorderRadius.circular(14.h),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 8.h),
      child: Column(
        spacing: 8.h,
        children: [_buildSectionHeader(), _buildCardContent(context)],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            quickDeliveryModel.title ?? "",
            style: TextStyleHelper.instance.title16RegularCairo.copyWith(
              color: _getTitleColor(),
            ),
          ),
          SizedBox(width: 6.h),
          CustomImageView(
            imagePath: _getTitleIcon(),
            width: 20.h,
            height: 20.h,
          ),
        ],
      ),
    );
  }

  Widget _buildCardContent(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: appTheme.white_A700,
        border: Border.all(color: appTheme.gray_500),
        borderRadius: BorderRadius.circular(10.h),
      ),
      padding: EdgeInsets.symmetric(horizontal: 30.h, vertical: 12.h),
      child: Column(
        spacing: 6.h,
        children: [
          _buildMapSection(context),
          _buildSpecialNeedsSection(),
          _buildActionButton(),
        ],
      ),
    );
  }

  Widget _buildMapSection(BuildContext context) {
    return GestureDetector(
      onTap: onMapTap,
      child: CustomOverlayCard(
        text: "الـخـريـطـة",
        backgroundColor: appTheme.color770000,
        onTap: onMapTap,
      ),
    );
  }

  Widget _buildSpecialNeedsSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          quickDeliveryModel.subtitle ?? "",
          style: TextStyleHelper.instance.label10RegularCairo.copyWith(
            color: appTheme.black_900,
          ),
        ),
        SizedBox(width: 6.h),
        CustomImageView(
          imagePath: ImageConstant.imgComponentUiCheckboxNormal,
          width: 16.h,
          height: 16.h,
        ),
      ],
    );
  }

  Widget _buildActionButton() {
    return Padding(
      padding: EdgeInsets.only(bottom: 2.h),
      child: CustomButton(
        text: quickDeliveryModel.buttonText ?? "",
        width: double.infinity,
        rightIcon: ImageConstant.imgIconBlack9000120x18,
        backgroundColor: appTheme.blue_200,
        onPressed: onButtonTap,
      ),
    );
  }

  Color _getTitleColor() {
    if (quickDeliveryModel.title?.contains("السريعة") == true) {
      return Color(0xFFDB2727);
    }
    return Color(0xFF0A0A0A);
  }

  String _getTitleIcon() {
    if (quickDeliveryModel.title?.contains("السريعة") == true) {
      return "assets/images/img_icon_red_700.svg";
    }
    return "assets/images/img_icon_blue_a700_20x20.svg";
  }
}
