import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:flutter/cupertino.dart';

List<String> settingsScreensPaths = [
  RoutePaths.accountDataPath,
  RoutePaths.workingSchedule,
  RoutePaths.hostsLinkScreen,
  RoutePaths.cancelationRequests,
  RoutePaths.financialTransactionPath,
  RoutePaths.notificationPath,
  RoutePaths.studentPreferencesPath,
  RoutePaths.aboutAppPath,
  RoutePaths.changePassword,
];

class SettingItemModel {
  final String icon;
  final String label;

  SettingItemModel({required this.icon, required this.label});
}

List<SettingItemModel> settingsItemsList(BuildContext context) {
  final lang = context.loc!;
  return [
    SettingItemModel(
      icon: MyImages.drawerProfile,
      label: lang.accountInformation,
    ),
    SettingItemModel(icon: MyImages.walletMinus, label: lang.schedule),
    SettingItemModel(icon: MyImages.addingSquare, label: lang.addLinks),
    SettingItemModel(
      icon: MyImages.walletMinus,
      label: lang.lectureCancellationRequests,
    ),
    SettingItemModel(
      icon: MyImages.walletMinus,
      label: lang.financialTransactions,
    ),
    SettingItemModel(icon: MyImages.walletMinus, label: lang.notifications),
    SettingItemModel(
      icon: MyImages.walletMinus,
      label: lang.studentPreferences,
    ),
    SettingItemModel(icon: MyImages.walletMinus, label: lang.aboutApp),
    SettingItemModel(icon: MyImages.walletMinus, label: lang.changePassword),
  ];
}
