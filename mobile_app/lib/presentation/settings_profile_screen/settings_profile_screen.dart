import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_edit_text.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_phone_number_input.dart';
import '../../widgets/custom_switch.dart';
import './bloc/settings_profile_bloc.dart';
import './models/settings_profile_model.dart';

class SettingsProfileScreen extends StatelessWidget {
  SettingsProfileScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<SettingsProfileBloc>(
      create: (context) => SettingsProfileBloc(
        SettingsProfileState(settingsProfileModel: SettingsProfileModel()),
      )..add(SettingsProfileInitialEvent()),
      child: SettingsProfileScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.white_A700,
      body: BlocConsumer<SettingsProfileBloc, SettingsProfileState>(
        listener: (context, state) {
          if (state.isNavigatingToAddVehicle ?? false) {
            NavigatorService.pushNamed(AppRoutes.addVehicleScreen);
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              _buildAppBarSection(context, state),
              Expanded(child: _buildMainContent(context, state)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAppBarSection(BuildContext context, SettingsProfileState state) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: 10.h,
        right: 16.h,
        bottom: 10.h,
        left: 16.h,
      ),
      decoration: BoxDecoration(color: appTheme.blue_200),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40.h,
            child: CustomAppBar(
              showBackButton: true,
              backgroundColor: appTheme.transparentCustom,
              height: 20.h,
              onBackPressed: () => NavigatorService.goBack(),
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
                      margin: EdgeInsets.only(left: 32.h),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomImageView(
                            imagePath: ImageConstant.img14,
                            width: 188.h,
                            height: 88.h,
                          ),
                          CustomImageView(
                            imagePath: ImageConstant.img15,
                            width: 178.h,
                            height: 74.h,
                            margin: EdgeInsets.only(right: 10.h, top: 8.h),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Text(
                    'تحديث بياناتك وإضافة مركبتك بسهولة',
                    style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                      color: appTheme.black_900,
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

  Widget _buildMainContent(BuildContext context, SettingsProfileState state) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(top: 12.h, right: 26.h, left: 26.h),
        child: Column(
          children: [
            _buildSettingsHeader(context, state),
            SizedBox(height: 4.h),
            _buildPhoneNumberSection(context, state),
            SizedBox(height: 12.h),
            _buildNameChangeSection(context, state),
            SizedBox(height: 18.h),
            _buildVehicleSection(context, state),
            SizedBox(height: 20.h),
            _buildAddVehicleButton(context, state),
            SizedBox(height: 28.h),
            _buildLanguageSection(context, state),
            SizedBox(height: 32.h),
            _buildTechnicalSupportSection(context, state),
            SizedBox(height: 42.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsHeader(
    BuildContext context,
    SettingsProfileState state,
  ) {
    return Container(
      margin: EdgeInsets.only(left: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlocSelector<SettingsProfileBloc, SettingsProfileState, bool>(
            selector: (state) => state.isNotificationEnabled ?? false,
            builder: (context, isNotificationEnabled) {
              return Container(
                margin: EdgeInsets.only(top: 6.h),
                child: CustomSwitch(
                  value: isNotificationEnabled,
                  onChanged: (value) {
                    context.read<SettingsProfileBloc>().add(
                      NotificationToggleEvent(isEnabled: value),
                    );
                  },
                ),
              );
            },
          ),
          Text(
            'الاعـــدادات',
            style: TextStyleHelper.instance.headline24BoldCairo,
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneNumberSection(
    BuildContext context,
    SettingsProfileState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'تغيير رقم الجوال',
          style: TextStyleHelper.instance.title16BoldCairo,
        ),
        SizedBox(height: 2.h),
        BlocSelector<
          SettingsProfileBloc,
          SettingsProfileState,
          TextEditingController?
        >(
          selector: (state) => state.phoneController,
          builder: (context, phoneController) {
            return CustomPhoneNumberInput(
              controller: phoneController,
              initialCountryCode: 'SA',
              placeholder: '5xxxxxxxx',
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'رقم الجوال مطلوب';
                }
                if ((value?.length ?? 0) < 9) {
                  return 'رقم الجوال غير صحيح';
                }
                return null;
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildNameChangeSection(
    BuildContext context,
    SettingsProfileState state,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('تغيير الأسم', style: TextStyleHelper.instance.title16BoldCairo),
          SizedBox(height: 4.h),
          BlocSelector<
            SettingsProfileBloc,
            SettingsProfileState,
            TextEditingController?
          >(
            selector: (state) => state.nameController,
            builder: (context, nameController) {
              return CustomEditText(
                controller: nameController,
                placeholder: 'الاسم بالكامل',
                textAlign: TextAlign.right,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'الاسم مطلوب';
                  }
                  return null;
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleSection(
    BuildContext context,
    SettingsProfileState state,
  ) {
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'تخصيص المركبات ',
              style: TextStyleHelper.instance.title16BoldCairo,
            ),
            SizedBox(height: 8.h),
            BlocSelector<SettingsProfileBloc, SettingsProfileState, String?>(
              selector: (state) => state.selectedVehicle,
              builder: (context, selectedVehicle) {
                return CustomDropdown(
                  items: state.vehicleDropdownItems ?? [],
                  value: selectedVehicle,
                  hintText: 'المركبات',
                  leftIcon: ImageConstant.imgGroup7Blue200,
                  leftIconWidth: 20.h,
                  leftIconHeight: 18.h,
                  onChanged: (value) {
                    context.read<SettingsProfileBloc>().add(
                      VehicleSelectionEvent(selectedVehicle: value),
                    );
                  },
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'يرجى اختيار مركبة';
                    }
                    return null;
                  },
                );
              },
            ),
          ],
        ),
        Positioned(
          top: 6.h,
          left: 14.h,
          child: CustomImageView(
            imagePath: ImageConstant.imgGroup8,
            width: 12.h,
            height: 12.h,
          ),
        ),
      ],
    );
  }

  Widget _buildAddVehicleButton(
    BuildContext context,
    SettingsProfileState state,
  ) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 36.h),
      child: CustomButton(
        text: 'إضافة مركبة جديدة',
        width: double.infinity,
        rightIcon: ImageConstant.imgIconBlack90020x18,
        backgroundColor: appTheme.blue_200,
        borderColor: appTheme.gray_500,
        onPressed: () {
          context.read<SettingsProfileBloc>().add(
            AddVehicleButtonPressedEvent(),
          );
        },
      ),
    );
  }

  Widget _buildLanguageSection(
    BuildContext context,
    SettingsProfileState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          margin: EdgeInsets.only(right: 2.h),
          child: Text(
            'اللغة',
            style: TextStyleHelper.instance.title16BoldCairo.copyWith(
              color: appTheme.gray_900,
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          margin: EdgeInsets.only(right: 6.h),
          padding: EdgeInsets.symmetric(horizontal: 6.h),
          decoration: BoxDecoration(
            border: Border.all(color: appTheme.blue_gray_100),
            borderRadius: BorderRadius.circular(18.h),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BlocSelector<SettingsProfileBloc, SettingsProfileState, bool>(
                selector: (state) => state.isArabicSelected ?? true,
                builder: (context, isArabicSelected) {
                  return GestureDetector(
                    onTap: () {
                      context.read<SettingsProfileBloc>().add(
                        LanguageSelectionEvent(isArabic: true),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 50.h),
                      decoration: BoxDecoration(
                        color: isArabicSelected
                            ? Color(0x669DD6EF)
                            : appTheme.transparentCustom,
                        borderRadius: BorderRadius.circular(14.h),
                        border: isArabicSelected
                            ? Border.all(color: appTheme.gray_500)
                            : null,
                        boxShadow: isArabicSelected
                            ? [
                                BoxShadow(
                                  color: appTheme.color3F0000,
                                  blurRadius: 4.h,
                                  offset: Offset(0, 4.h),
                                ),
                              ]
                            : null,
                      ),
                      child: Text(
                        'العــربـيــة',
                        style: TextStyleHelper.instance.body14RegularCairo
                            .copyWith(color: appTheme.black_900),
                      ),
                    ),
                  );
                },
              ),
              GestureDetector(
                onTap: () {
                  context.read<SettingsProfileBloc>().add(
                    LanguageSelectionEvent(isArabic: false),
                  );
                },
                child: Container(
                  margin: EdgeInsets.only(right: 40.h),
                  child: Text(
                    'الإنـجـلـيــزيــة',
                    style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                      color: appTheme.black_900,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTechnicalSupportSection(
    BuildContext context,
    SettingsProfileState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          margin: EdgeInsets.only(right: 2.h),
          child: Text(
            'الدعم الفني',
            style: TextStyleHelper.instance.body14BoldCairo.copyWith(
              color: appTheme.black_900,
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 8.h),
          child: Row(
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgImage32,
                width: 30.h,
                height: 30.h,
              ),
              SizedBox(width: 6.h),
              Text(
                '+966 ## ### ####',
                style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                  color: appTheme.black_900,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 4.h),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 8.h),
          child: Row(
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgImage33,
                width: 30.h,
                height: 32.h,
              ),
              SizedBox(width: 6.h),
              Text(
                'email@domain.com',
                style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                  color: appTheme.black_900,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
