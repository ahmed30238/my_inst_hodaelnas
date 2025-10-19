import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:flutter/cupertino.dart';

class AppBarModel {
  final String mainTitle;
  final String leadingTitle;

  AppBarModel({required this.mainTitle, required this.leadingTitle});
}

List<AppBarModel> appBarModel(BuildContext context) {
  final lang = context.loc!;
  return [
    AppBarModel(mainTitle: "notUsed", leadingTitle: "notUsed"),
    AppBarModel(mainTitle: lang.examsAssignments, leadingTitle: lang.back),
    AppBarModel(mainTitle: lang.community, leadingTitle: lang.back),
    AppBarModel(mainTitle: lang.schedule, leadingTitle: lang.exams),
  ];
}


List<String> layoutAppbarActionIcons = [
  "notUsed",
  "notUsed",
  MyImages.messages,
  MyImages.addingSquare,
];
