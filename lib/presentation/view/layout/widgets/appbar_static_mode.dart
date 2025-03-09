import 'package:eazifly/core/images/my_images.dart';

class AppBarModel {
  final String mainTitle;
  final String leadingTitle;

  AppBarModel({
    required this.mainTitle,
    required this.leadingTitle,
  });
}

List<AppBarModel> appBarModel = [
  AppBarModel(mainTitle: "notUsed", leadingTitle: "notUsed"),
  AppBarModel(mainTitle: "الاختبارات والتسليمات", leadingTitle: "back"),
  AppBarModel(mainTitle: "مجتمعنا", leadingTitle: "عودة"),
  AppBarModel(mainTitle: "المواعيد", leadingTitle: "الاختبارات"),
];
List<String> layoutAppbarActionIcons = [
  "notUsed",
  MyImages.notification,
  MyImages.messages,
  MyImages.addingSquare,
];
