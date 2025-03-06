class StudentStatsData {
  final String evaluationTitle;
  final String percentage;

  StudentStatsData({required this.evaluationTitle, required this.percentage});
}

List<StudentStatsData> dataList = [
  StudentStatsData(
    evaluationTitle: "مستوي الطالب",
    percentage: "80%",
  ),
  StudentStatsData(
    evaluationTitle: "عدد الطلاب",
    percentage: "18 طالب",
  ),
  StudentStatsData(
    evaluationTitle: "نسبة التجديد",
    percentage: "78 %",
  ),
];
