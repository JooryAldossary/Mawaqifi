import 'package:flutter/material.dart';
import '../presentation/settings_profile_screen/settings_profile_screen.dart';
import '../presentation/website_confirmation_screen/website_confirmation_screen.dart';
import '../presentation/report_submission_screen/report_submission_screen.dart';
import '../presentation/add_vehicle_screen/add_vehicle_screen.dart';
import '../presentation/jewelry_store_map_screen/jewelry_store_map_screen.dart';

import '../presentation/app_navigation_screen/app_navigation_screen.dart';

class AppRoutes {
  static const String settingsProfileScreen = '/settings_profile_screen';
  static const String websiteConfirmationScreen =
      '/website_confirmation_screen';
  static const String reportSubmissionScreen = '/report_submission_screen';
  static const String addVehicleScreen = '/add_vehicle_screen';
  static const String jewelryStoreMapScreen = '/jewelry_store_map_screen';

  static const String appNavigationScreen = '/app_navigation_screen';
  static const String initialRoute = '/';

  static Map<String, WidgetBuilder> get routes => {
    settingsProfileScreen: SettingsProfileScreen.builder,
    websiteConfirmationScreen: WebsiteConfirmationScreen.builder,
    reportSubmissionScreen: ReportSubmissionScreen.builder,
    addVehicleScreen: AddVehicleScreen.builder,
    jewelryStoreMapScreen: JewelryStoreMapScreen.builder,
    appNavigationScreen: AppNavigationScreen.builder,
    initialRoute: AppNavigationScreen.builder,
  };
}
