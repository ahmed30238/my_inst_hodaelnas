import 'dart:ui';

class StudentDataModel {
  final String name;
  final String age;
  final String renewalDate;
  final String attendancePrecent;
  final Color? textColor;

  StudentDataModel(
      {required this.name,
      required this.age,
      required this.renewalDate,
      required this.attendancePrecent,
      this.textColor});
}

var titles = StudentDataModel(
  name: "اسم الطالب",
  age: "العمر",
  renewalDate: "موعد التجديد",
  attendancePrecent: "نسبة الحضور",
);
var studentDataModel = StudentDataModel(
  name: "محمود عمر",
  age: "16",
  renewalDate: "22-4-2025",
  attendancePrecent: "78 %",
);
