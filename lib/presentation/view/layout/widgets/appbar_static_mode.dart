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
  AppBarModel(mainTitle: "تعديل اسئلة الإختبار", leadingTitle: "عودة"),
  AppBarModel(mainTitle: "المواعيد", leadingTitle: "الاختبارات"),
];