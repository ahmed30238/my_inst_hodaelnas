class QBankAppBarModel {
  final String mainTitle;
  final String leadingTitle;

  QBankAppBarModel({required this.mainTitle, required this.leadingTitle});
}

var qBankAppBarModelList = [
  QBankAppBarModel(mainTitle: "mainTitle", leadingTitle: "leadingTitle"),
  QBankAppBarModel(
    mainTitle: "إنشاء إختبار من بنك أسئلة",
    leadingTitle: "عودة",
  ),
  QBankAppBarModel(mainTitle: "بنك الأسئلة", leadingTitle: "عودة"),
  QBankAppBarModel(mainTitle: " نشر الإختبار", leadingTitle: "بنك الأسئلة"),
];
