import 'package:eazifly/core/extensions/context.dart';
import 'package:flutter/cupertino.dart';

class StudentStatsData {
  final String evaluationTitle;
  final String percentage;

  StudentStatsData({required this.evaluationTitle, required this.percentage});
}

List<StudentStatsData> dataList(BuildContext context) {
  var lang = context.loc!;

  return [
    StudentStatsData(evaluationTitle: lang.studentLevel, percentage: "80%"),
    StudentStatsData(
      evaluationTitle: lang.studentsCount,
      percentage: "18 طالب",
    ),
    StudentStatsData(evaluationTitle: lang.renewalPercent, percentage: "78 %"),
  ];
}
