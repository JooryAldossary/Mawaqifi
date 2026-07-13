import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_image_view.dart';
import './bloc/website_confirmation_bloc.dart';
import './models/website_confirmation_model.dart';

class WebsiteConfirmationScreen extends StatelessWidget {
  WebsiteConfirmationScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<WebsiteConfirmationBloc>(
      create: (context) => WebsiteConfirmationBloc(
        WebsiteConfirmationState(
          websiteConfirmationModel: WebsiteConfirmationModel(),
        ),
      )..add(WebsiteConfirmationInitialEvent()),
      child: WebsiteConfirmationScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.white_A700,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(128.h),
        child: CustomAppBar(
          showComplexLayout: true,
          description: 'تفاصيل موقفك مع إمكانية الإرشاد إليه أو مسحه',
          onBackPressed: () => NavigatorService.goBack(),
        ),
      ),
      body: BlocConsumer<WebsiteConfirmationBloc, WebsiteConfirmationState>(
        listener: (context, state) {
          if (state.isNavigateToGuidance ?? false) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('جاري الإرشاد إلى سيارتك')));
          }
          if (state.isDeleted ?? false) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('تم مسح الموقف بنجاح')));
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(top: 14.h, right: 20.h, left: 20.h),
              child: Column(
                children: [
                  _buildConfirmationBadge(context),
                  SizedBox(height: 16.h),
                  _buildDetailsCard(context, state),
                  SizedBox(height: 20.h),
                  _buildGuidanceButton(context),
                  SizedBox(height: 12.h),
                  _buildDeleteButton(context),
                  SizedBox(height: 18.h),
                  _buildGuidanceInfo(context),
                  SizedBox(height: 26.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildConfirmationBadge(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 22.h, vertical: 4.h),
      decoration: BoxDecoration(
        color: appTheme.gray_100_03,
        border: Border.all(color: appTheme.green_A100, width: 1.h),
        borderRadius: BorderRadius.circular(14.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'تم تأكيد موقع الموقف',
                style: TextStyleHelper.instance.title16BoldCairo.copyWith(
                  color: appTheme.green_900,
                ),
              ),
              SizedBox(width: 16.h),
              Stack(
                alignment: Alignment.center,
                children: [
                  CustomImageView(
                    imagePath: ImageConstant.imgVectorGreenA70001,
                    width: 18.h,
                    height: 18.h,
                  ),
                  CustomImageView(
                    imagePath: ImageConstant.imgVectorGreenA700018x10,
                    width: 10.h,
                    height: 8.h,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Padding(
            padding: EdgeInsets.only(right: 34.h),
            child: Text(
              'يتم تتبّع موقع موقف سيارتك',
              style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                color: appTheme.teal_900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsCard(
    BuildContext context,
    WebsiteConfirmationState state,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white_A700,
        border: Border.all(color: appTheme.gray_500, width: 1.h),
        borderRadius: BorderRadius.circular(14.h),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'تفاصيل الموقف',
                style: TextStyleHelper.instance.title16RegularCairo,
              ),
              SizedBox(width: 8.h),
              CustomImageView(
                imagePath: ImageConstant.imgIconBlue200,
                width: 28.h,
                height: 24.h,
              ),
            ],
          ),
          SizedBox(height: 14.h),
          _buildDetailRow(
            'الوجهة',
            state.websiteConfirmationModel?.destination ?? '...',
          ),
          SizedBox(height: 12.h),
          _buildDetailRow(
            'نوع الموقف',
            state.websiteConfirmationModel?.parkingType ?? '...',
          ),
          SizedBox(height: 12.h),
          _buildDetailRow(
            'زمن الوقوف',
            state.websiteConfirmationModel?.parkingTime ?? '...',
          ),
          SizedBox(height: 12.h),
          _buildDetailRow(
            'الرسوم',
            state.websiteConfirmationModel?.fees ?? '...',
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: appTheme.color190000, width: 1.h),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(value, style: TextStyleHelper.instance.body14RegularArimo),
          Text(
            label,
            style: TextStyleHelper.instance.body14BoldCairo.copyWith(
              color: appTheme.gray_900_01,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuidanceButton(BuildContext context) {
    return BlocBuilder<WebsiteConfirmationBloc, WebsiteConfirmationState>(
      builder: (context, state) {
        return CustomButton(
          text: 'أرشــدنــي إلــى سـيــارتــي',
          width: double.infinity,
          rightIcon: ImageConstant.imgIconWhiteA700,
          backgroundColor: appTheme.blue_A700,
          textColor: appTheme.whiteCustom,
          onPressed: () {
            context.read<WebsiteConfirmationBloc>().add(GuidanceTappedEvent());
          },
        );
      },
    );
  }

  Widget _buildDeleteButton(BuildContext context) {
    return BlocBuilder<WebsiteConfirmationBloc, WebsiteConfirmationState>(
      builder: (context, state) {
        return CustomButton(
          text: 'مـســح الـمــوقــف',
          width: double.infinity,
          rightIcon: ImageConstant.imgIconRedA70001,
          textColor: appTheme.red_A700_01,
          borderColor: appTheme.red_100,
          backgroundColor: appTheme.whiteCustom,
          onPressed: () {
            context.read<WebsiteConfirmationBloc>().add(
              DeleteParkingTappedEvent(),
            );
          },
        );
      },
    );
  }

  Widget _buildGuidanceInfo(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 4.h),
      decoration: BoxDecoration(
        color: appTheme.yellow_50,
        border: Border.all(color: appTheme.deep_orange_900, width: 1.h),
        borderRadius: BorderRadius.circular(14.h),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'إرشــاد',
                  style: TextStyleHelper.instance.title16BoldCairo.copyWith(
                    color: appTheme.deep_orange_900,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'التقط صورة للمعالم القريبة لتتذكر موقعك بدقة عند عودتك لاحقًا.',
                  textAlign: TextAlign.right,
                  style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                    color: appTheme.deep_orange_900,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 14.h),
          CustomImageView(
            imagePath: ImageConstant.imgImage31,
            width: 26.h,
            height: 26.h,
          ),
        ],
      ),
    );
  }
}
