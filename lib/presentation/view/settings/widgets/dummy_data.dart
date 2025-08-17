import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';

List<String> settingsScreensPaths = [
  RoutePaths.accountDataPath,
  RoutePaths.workingSchedule,
  RoutePaths.addNewHosts,
  RoutePaths.cancelationRequests,
  RoutePaths.financialTransactionPath,
  RoutePaths.notificationPath,
  RoutePaths.settingsPath,
  RoutePaths.aboutAppPath,
  RoutePaths.changePassword,
];



class SettingItemModel {
  final String icon;
  final String label;

  SettingItemModel({required this.icon, required this.label});
}

List<SettingItemModel> settingsItemsList = [
  SettingItemModel(icon: MyImages.drawerProfile, label: "معلومات الحساب"),
  SettingItemModel(icon: MyImages.walletMinus, label: "المواعيد"),
  SettingItemModel(icon: MyImages.addingSquare, label: "إضافة روابط"),
  SettingItemModel(icon: MyImages.walletMinus, label: "طلبات الغاء المحاضرة"),
  SettingItemModel(icon: MyImages.walletMinus, label: "المعاملات المالية"),
  SettingItemModel(icon: MyImages.walletMinus, label: "الاشعارات"),
  SettingItemModel(icon: MyImages.walletMinus, label: "الاعدادات"),
  SettingItemModel(icon: MyImages.walletMinus, label: "عن التطبيق"),
  SettingItemModel(icon: MyImages.walletMinus, label: "تغيير كلمة المرور"),
];