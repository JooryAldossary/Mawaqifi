import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_edit_text.dart';
import '../../widgets/custom_icon_button.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_radio_group.dart';
import './bloc/report_submission_bloc.dart';
import './models/report_submission_model.dart';

class ReportSubmissionScreen extends StatelessWidget {
  ReportSubmissionScreen({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return BlocProvider<ReportSubmissionBloc>(
      create: (context) => ReportSubmissionBloc(
        ReportSubmissionState(reportSubmissionModel: ReportSubmissionModel()),
      )..add(ReportSubmissionInitialEvent()),
      child: ReportSubmissionScreen(),
    );
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.white_A700,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(128.h),
        child: CustomAppBar(
          showComplexLayout: true,
          description: 'ساهم في الحفاظ على النظام عبر تقديم بلاغك بسهولة',
          backgroundColor: appTheme.blue_200,
          onBackPressed: () => NavigatorService.goBack(),
        ),
      ),
      body: BlocConsumer<ReportSubmissionBloc, ReportSubmissionState>(
        listener: (context, state) {
          if (state.isSubmissionSuccess ?? false) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('تم تقديم التقرير بنجاح'),
                backgroundColor: appTheme.greenCustom,
              ),
            );
            NavigatorService.goBack();
          }
          if (state.hasError ?? false) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.errorMessage ?? 'حدث خطأ أثناء تقديم التقرير',
                ),
                backgroundColor: appTheme.redCustom,
              ),
            );
          }
          if (state.showPermissionDialog ?? false) {
            _showPermissionDialog(context);
          }
        },
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildNotificationBanner(context),
                  SizedBox(height: 16.h),
                  _buildReportTypeSection(context, state),
                  SizedBox(height: 18.h),
                  _buildLocationSection(context, state),
                  SizedBox(height: 10.h),
                  _buildPreciseLocationButton(context),
                  SizedBox(height: 22.h),
                  _buildDescriptionSection(context, state),
                  SizedBox(height: 26.h),
                  _buildImageAttachmentSection(context, state),
                  SizedBox(height: 20.h),
                  _buildSubmitButton(context, state),
                  SizedBox(height: 32.h),
                  _buildPrivacyNotice(context),
                  SizedBox(height: 54.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNotificationBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.gray_100,
        borderRadius: BorderRadius.circular(14.h),
        border: Border.all(color: appTheme.indigo_800, width: 0),
      ),
      child: Row(
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgContainer,
            height: 20.h,
            width: 20.h,
          ),
          SizedBox(width: 14.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'كن جزءًا من تحسين استخدام مواقف السيارات',
                  style: TextStyleHelper.instance.body14BoldCairo,
                ),
                SizedBox(height: 2.h),
                Text(
                  'أبلغ عن أي موقف مخالف للمساهمة في تنظيم المواقف وضمان توفرها للجميع.',
                  style: TextStyleHelper.instance.label11RegularCairo,
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportTypeSection(
    BuildContext context,
    ReportSubmissionState state,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(26.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.h),
        border: Border.all(color: appTheme.gray_500, width: 1.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'نوع البلاغ *',
            style: TextStyleHelper.instance.title16BoldCairo.copyWith(
              color: appTheme.black_900_01,
            ),
          ),
          SizedBox(height: 6.h),
          CustomRadioGroup<String>(
            options: [
              CustomRadioOption(
                value: 'illegal_parking',
                label: 'مواقف غير قانونية',
              ),
              CustomRadioOption(
                value: 'disabled_parking',
                label: 'مخالفة موقف ذوي الهمم',
              ),
              CustomRadioOption(
                value: 'double_parking',
                label: 'الوقوف في صفّين',
              ),
              CustomRadioOption(value: 'other', label: 'مخالفة أخرى'),
            ],
            selectedValue: state.reportSubmissionModel?.selectedReportType,
            onChanged: (value) {
              context.read<ReportSubmissionBloc>().add(
                ReportTypeChangedEvent(reportType: value ?? ''),
              );
            },
            spacing: 20.h,
          ),
        ],
      ),
    );
  }

  Widget _buildLocationSection(
    BuildContext context,
    ReportSubmissionState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 24.h),
          child: Text(
            'الموقع *',
            style: TextStyleHelper.instance.title16BoldCairo.copyWith(
              color: appTheme.black_900_01,
            ),
          ),
        ),
        SizedBox(height: 2.h),
        CustomEditText(
          controller: state.locationController,
          placeholder: 'يرجى ذكر اسم الوجهة والمنطقة ...',
          rightIcon: ImageConstant.imgVectorBlueGray300,
          backgroundColor: appTheme.gray_100_02,
          borderColor: appTheme.transparentCustom,
          borderRadius: 8.h,
          textAlign: TextAlign.right,
          validator: (value) {
            if (value?.isEmpty ?? true) {
              return 'هذا الحقل مطلوب';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildPreciseLocationButton(BuildContext context) {
    return CustomButton(
      text: 'حــدد الـمــوقــف بـدقــة',
      width: double.infinity,
      height: 44.h,
      rightIcon: ImageConstant.imgIconBlack90020x20,
      backgroundColor: appTheme.blue_200,
      textColor: appTheme.blackCustom,
      borderColor: appTheme.gray_500,
      borderRadius: 8.h,
      onPressed: () {
        context.read<ReportSubmissionBloc>().add(PreciseLocationTappedEvent());
      },
    );
  }

  Widget _buildDescriptionSection(
    BuildContext context,
    ReportSubmissionState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 26.h),
          child: Text(
            'الوصف *',
            style: TextStyleHelper.instance.title16BoldCairo.copyWith(
              color: appTheme.black_900_01,
            ),
          ),
        ),
        SizedBox(height: 2.h),
        CustomEditText(
          controller: state.descriptionController,
          placeholder:
              'اذكر تفاصيل المخالفة ...\nقم بتضمين بيانات المركبة، رقم الموقف، أو أي معلومات أخرى ذات صلة',
          backgroundColor: appTheme.gray_100_02,
          borderColor: appTheme.transparentCustom,
          borderRadius: 8.h,
          maxLines: 5,
          textAlign: TextAlign.right,
          validator: (value) {
            if (value?.isEmpty ?? true) {
              return 'هذا الحقل مطلوب';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildImageAttachmentSection(
    BuildContext context,
    ReportSubmissionState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 26.h),
          child: Text(
            'إرفاق صورة (اختياري)',
            style: TextStyleHelper.instance.title16BoldCairo.copyWith(
              color: appTheme.black_900_01,
            ),
          ),
        ),
        SizedBox(height: 2.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 26.h),
          decoration: BoxDecoration(
            color: appTheme.gray_50_01,
            borderRadius: BorderRadius.circular(14.h),
            border: Border.all(color: appTheme.blue_gray_100_01, width: 2.h),
          ),
          child: Column(
            children: [
              if (state.capturedImagePath == null)
                CustomIconButton(
                  iconPath: ImageConstant.imgIconGray60001,
                  width: 64.h,
                  height: 64.h,
                  backgroundColor: appTheme.gray_200,
                  borderRadius: BorderRadius.circular(32.h),
                  onTap: () {
                    context.read<ReportSubmissionBloc>().add(
                      AddPhotoTappedEvent(),
                    );
                  },
                )
              else
                Container(
                  width: 120.h,
                  height: 120.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.h),
                    border: Border.all(color: appTheme.gray_200),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.h),
                    child: CustomImageView(
                      imagePath: state.capturedImagePath!,
                      width: 120.h,
                      height: 120.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              SizedBox(height: 8.h),
              if (state.capturedImagePath == null) ...[
                Text(
                  'اضف صورة',
                  style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                    color: appTheme.gray_900_01,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'تساعد الصور في تأكيد صحة المخالفة',
                  style: TextStyleHelper.instance.body12RegularCairo.copyWith(
                    color: appTheme.gray_600_01,
                  ),
                ),
                SizedBox(height: 12.h),
                CustomButton(
                  text: 'التقط صورة',
                  width: 132.h,
                  height: 31.h,
                  rightIcon: ImageConstant.imgIconBlack90001,
                  backgroundColor: appTheme.whiteCustom,
                  textColor: appTheme.black_900_01,
                  borderColor: appTheme.color190000,
                  borderRadius: 8.h,
                  onPressed: () {
                    context.read<ReportSubmissionBloc>().add(
                      TakePhotoTappedEvent(),
                    );
                  },
                ),
              ] else ...[
                Text(
                  'تم إرفاق الصورة بنجاح',
                  style: TextStyleHelper.instance.body14MediumCairo,
                ),
                SizedBox(height: 8.h),
                CustomButton(
                  text: 'تغيير الصورة',
                  width: 132.h,
                  height: 31.h,
                  backgroundColor: appTheme.gray_200,
                  textColor: appTheme.black_900_01,
                  borderRadius: 8.h,
                  onPressed: () {
                    context.read<ReportSubmissionBloc>().add(
                      TakePhotoTappedEvent(),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context, ReportSubmissionState state) {
    return CustomButton(
      text: 'تـقــديــم الـتـقــريــر',
      width: double.infinity,
      height: 44.h,
      rightIcon: ImageConstant.imgIconBlack90018x20,
      backgroundColor: appTheme.blue_200,
      textColor: appTheme.blackCustom,
      borderColor: appTheme.gray_500,
      borderRadius: 8.h,
      onPressed: (state.isLoading ?? false)
          ? null
          : () {
              if (_formKey.currentState?.validate() ?? false) {
                context.read<ReportSubmissionBloc>().add(SubmitReportEvent());
              }
            },
    );
  }

  Widget _buildPrivacyNotice(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.yellow_50,
        borderRadius: BorderRadius.circular(14.h),
        border: Border.all(color: appTheme.deep_orange_900, width: 1.h),
      ),
      child: Row(
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgImage31,
            height: 26.h,
            width: 26.h,
          ),
          SizedBox(width: 12.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'تنويه الخصوصية',
                  style: TextStyleHelper.instance.title16BoldCairo.copyWith(
                    color: appTheme.deep_orange_900,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'سيصل تقريرك إلى الجهات المختصة، وسيتم الحفاظ على سرية بياناتك الشخصية.',
                  style: TextStyleHelper.instance.body14RegularCairo.copyWith(
                    color: appTheme.deep_orange_900,
                  ),
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showPermissionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('إذن الكاميرا'),
        content: Text('يحتاج التطبيق إلى إذن الكاميرا لالتقاط الصور'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text('الإعدادات'),
          ),
        ],
      ),
    );
  }
}
