import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_edit_text.dart';
import '../../widgets/custom_image_view.dart';
import './bloc/add_vehicle_bloc.dart';
import './models/add_vehicle_model.dart';

class AddVehicleScreen extends StatelessWidget {
  AddVehicleScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<AddVehicleBloc>(
      create: (context) =>
          AddVehicleBloc(AddVehicleState(addVehicleModel: AddVehicleModel()))
            ..add(AddVehicleInitialEvent()),
      child: AddVehicleScreen(),
    );
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.white_A700,
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildHeaderSection(context),
            Expanded(child: _buildFormSection(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 10.h),
      decoration: BoxDecoration(color: appTheme.blue_200),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36.h,
            child: CustomAppBar(
              showBackButton: true,
              backgroundColor: appTheme.transparentCustom,
              height: 20.h,
              onBackPressed: () => Navigator.pop(context),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(top: 6.h),
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      width: 188.h,
                      height: 88.h,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomImageView(
                            imagePath: ImageConstant.img14,
                            height: 88.h,
                            width: 188.h,
                          ),
                          CustomImageView(
                            imagePath: ImageConstant.img15,
                            height: 74.h,
                            width: 178.h,
                            margin: EdgeInsets.only(right: 10.h, top: 8.h),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      "إدخال بيانات مركبتك لإضافتها إلى حسابك",
                      style: TextStyleHelper.instance.body14RegularCairo
                          .copyWith(color: appTheme.black_900),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormSection(BuildContext context) {
    return BlocConsumer<AddVehicleBloc, AddVehicleState>(
      listener: (context, state) {
        if (state.isSuccess ?? false) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('تمت إضافة المركبة بنجاح'),
              backgroundColor: appTheme.greenCustom,
            ),
          );
          NavigatorService.pushNamed(AppRoutes.settingsProfileScreen);
        }
        if (state.hasError ?? false) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('حدث خطأ، يرجى المحاولة مرة أخرى'),
              backgroundColor: appTheme.redCustom,
            ),
          );
        }
      },
      builder: (context, state) {
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.h, 18.h, 16.h, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildPageTitle(context),
              SizedBox(height: 10.h),
              _buildVehicleNameSection(context, state),
              SizedBox(height: 24.h),
              _buildVehicleTypeSection(context, state),
              SizedBox(height: 22.h),
              _buildLicensePlateSection(context),
              SizedBox(height: 24.h),
              _buildDataAccuracyInfo(context),
              SizedBox(height: 26.h),
              _buildAddVehicleButton(context, state),
              SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPageTitle(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      margin: EdgeInsets.only(right: 12.h),
      child: Text(
        "إضافة مركبة جديدة",
        style: TextStyleHelper.instance.headline24BoldCairo,
      ),
    );
  }

  Widget _buildVehicleNameSection(BuildContext context, AddVehicleState state) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: 4.h,
        children: [
          Text(
            "اسم مختصر للمركبة",
            style: TextStyleHelper.instance.title16BoldCairo,
          ),
          CustomEditText(
            controller: state.vehicleNameController,
            placeholder: " مثال: سيارة أبوي...",
            textAlign: TextAlign.right,
            validator: _validateVehicleName,
            backgroundColor: appTheme.white_A700,
            borderColor: appTheme.gray_300_01,
            borderRadius: 8.h,
            padding: EdgeInsets.fromLTRB(16.h, 8.h, 16.h, 2.h),
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleTypeSection(BuildContext context, AddVehicleState state) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: 4.h,
        children: [
          Text("نوع المركبة", style: TextStyleHelper.instance.title16BoldCairo),
          CustomEditText(
            controller: state.vehicleTypeController,
            placeholder: " مثال: فورد،كامري...",
            textAlign: TextAlign.right,
            validator: _validateVehicleType,
            backgroundColor: appTheme.white_A700,
            borderColor: appTheme.gray_300_01,
            borderRadius: 8.h,
            padding: EdgeInsets.fromLTRB(16.h, 8.h, 16.h, 2.h),
          ),
        ],
      ),
    );
  }

  Widget _buildLicensePlateSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          margin: EdgeInsets.only(right: 12.h),
          child: Text(
            "لوحة المركبة",
            style: TextStyleHelper.instance.title16BoldCairo,
          ),
        ),
        SizedBox(height: 2.h),
        Container(
          width: double.infinity,
          height: 140.h,
          margin: EdgeInsets.symmetric(horizontal: 17.h),
          decoration: BoxDecoration(
            color: appTheme.whiteCustom,
            borderRadius: BorderRadius.circular(8.h),
            border: Border.all(color: appTheme.gray_300_01, width: 1.h),
          ),
          child: _buildLicensePlatePreview(context),
        ),
      ],
    );
  }

  Widget _buildLicensePlatePreview(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.h),
      child: Row(
        children: [
          // Saudi Arabia flag and text section
          Container(
            width: 80.h,
            decoration: BoxDecoration(
              color: appTheme.colorFF006C,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(8.h),
                bottomRight: Radius.circular(8.h),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgContainer,
                  height: 20.h,
                  width: 20.h,
                ),
                SizedBox(height: 4.h),
                Text(
                  "السعودية",
                  style: TextStyleHelper.instance.label10RegularCairo,
                ),
                Text(
                  "K S A",
                  style: TextStyleHelper.instance.label8RegularCairo,
                ),
              ],
            ),
          ),
          // License plate number sections
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: appTheme.whiteCustom,
                border: Border.all(color: appTheme.black_900, width: 2.h),
              ),
              child: Row(
                children: [
                  // Numbers section
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                        border: Border(
                          right: BorderSide(
                            color: appTheme.black_900,
                            width: 1.h,
                          ),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "١١١",
                            style: TextStyleHelper.instance.title18BoldCairo,
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              4,
                              (index) => Container(
                                margin: EdgeInsets.symmetric(horizontal: 2.h),
                                child: Text(
                                  "0",
                                  style:
                                      TextStyleHelper.instance.title16BoldCairo,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Letters section
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: double.infinity,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              3,
                              (index) => Container(
                                margin: EdgeInsets.symmetric(horizontal: 1.h),
                                child: Text(
                                  "A",
                                  style:
                                      TextStyleHelper.instance.title16BoldCairo,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataAccuracyInfo(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16.h, 4.h, 16.h, 4.h),
      margin: EdgeInsets.symmetric(horizontal: 2.h),
      decoration: BoxDecoration(
        color: appTheme.gray_100,
        borderRadius: BorderRadius.circular(14.h),
        border: Border.all(color: appTheme.indigo_800, width: 0),
      ),
      child: Row(
        spacing: 14.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: 4.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "احرص على صحة البيانات",
                    style: TextStyleHelper.instance.body14BoldCairo,
                  ),
                  Text(
                    "صحة البيانات تمكنك من تأكيد الحجز وحفظ الموقع",
                    style: TextStyleHelper.instance.label11RegularCairo,
                  ),
                ],
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 2.h),
            child: CustomImageView(
              imagePath: ImageConstant.imgContainer,
              height: 20.h,
              width: 20.h,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddVehicleButton(BuildContext context, AddVehicleState state) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 48.h),
      child: CustomButton(
        text: "إضافة المركبة",
        width: double.infinity,
        rightIcon: ImageConstant.imgIconBlack90020x18,
        backgroundColor: appTheme.blue_200,
        textColor: appTheme.black_900,
        borderColor: appTheme.gray_500,
        borderRadius: 8.h,
        padding: EdgeInsets.fromLTRB(30.h, 2.h, 0, 2.h),
        onPressed: (state.isLoading ?? false)
            ? null
            : () => _onAddVehiclePressed(context),
      ),
    );
  }

  String? _validateVehicleName(String? value) {
    if (value?.isEmpty ?? true) {
      return 'اسم المركبة مطلوب';
    }
    if (value!.length < 2) {
      return 'اسم المركبة قصير جداً';
    }
    return null;
  }

  String? _validateVehicleType(String? value) {
    if (value?.isEmpty ?? true) {
      return 'نوع المركبة مطلوب';
    }
    if (value!.length < 2) {
      return 'نوع المركبة قصير جداً';
    }
    return null;
  }

  void _onAddVehiclePressed(BuildContext context) {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AddVehicleBloc>().add(AddVehicleSubmitEvent());
    }
  }
}
