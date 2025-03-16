import 'dart:ui';

import 'package:eazifly/core/images/my_images.dart';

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
List<double> audioData = List.generate(100, (index) => (index % 5).toDouble());

class IconTextModel {
  final String icon;
  final String text;

  IconTextModel({required this.icon, required this.text});
}

var iconTextList = [
  IconTextModel(
    icon: MyImages.calender,
    text: "منذ 12 دقيقة",
  ),
  IconTextModel(
    icon: MyImages.clock,
    text: "12:30 م",
  ),
  IconTextModel(
    icon: MyImages.drawerSett,
    text: "30 دقيقة",
  ),
];

class ChartData {
  ChartData(this.x, this.y);
  final double x;
  final double y;
}

class SalesData {
  final String month;
  final double sales;

  SalesData(this.month, this.sales);
}
final List<ChartData> chartData = [
  ChartData(2010, 35),
  ChartData(2011, 28),
  ChartData(2012, 34),
  ChartData(2013, 32),
  ChartData(2014, 40)
];
class BtnColors {
  final Color textColor;
  final Color containerColor;
  final String text;

  BtnColors({
    required this.textColor,
    required this.containerColor,
    required this.text,
  });
}
class DeliverStatusModel {
  final String text;
  final Color color;
  final Color textColor;

  DeliverStatusModel({
    required this.text,
    required this.color,
    required this.textColor,
  });
}