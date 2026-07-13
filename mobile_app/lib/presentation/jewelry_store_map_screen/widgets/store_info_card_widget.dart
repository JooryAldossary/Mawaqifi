import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../models/store_item_model.dart';

class StoreInfoCardWidget extends StatelessWidget {
  final StoreItemModel storeModel;
  final VoidCallback? onTap;

  StoreInfoCardWidget({Key? key, required this.storeModel, this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: appTheme.white_A700,
          border: Border.all(color: appTheme.orange_100),
          borderRadius: BorderRadius.circular(10.h),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 2.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: Text(
                storeModel.storeName ?? "",
                style: TextStyleHelper.instance.headline24BoldCairo.copyWith(
                  color: appTheme.black_900,
                  fontSize: _getStoreTitleFontSize(),
                ),
              ),
            ),
            Text(
              storeModel.storeAddress ?? "",
              textAlign: TextAlign.right,
              style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                color: appTheme.blue_gray_500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _getStoreTitleFontSize() {
    if (storeModel.storeName?.contains("اليافعي") == true) {
      return 18.fSize;
    } else if (storeModel.storeName?.contains("الغنيم") == true) {
      return 18.fSize;
    } else if (storeModel.storeName?.contains("نص كيلو") == true) {
      return 16.fSize;
    }
    return 16.fSize;
  }
}
