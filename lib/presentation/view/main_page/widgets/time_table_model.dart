import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
class TimeTableModel {
  final String buttonText;
  final Color lineColor;
  final Color containerColor;
  final Color buttonColor;

  TimeTableModel({
    required this.buttonText,
    required this.lineColor,
    required this.buttonColor,
    required this.containerColor,
  });
}

List<TimeTableModel> timeTableChars = [
  TimeTableModel(
      buttonText: "إعادة دخول",
      lineColor: MainColors.greenTeal,
      containerColor: MainColors.lightgreenTeal,
      buttonColor: MainColors.greenTeal),
  TimeTableModel(
    buttonText: "12 ساعة : 30 دقيقة",
    lineColor: Colors.red,
    containerColor: MainColors.lightRed,
    buttonColor: Colors.red,
  ),
  TimeTableModel(
    buttonText: "تقرير المحاضرة",
    lineColor: MainColors.blueTextColor,
    containerColor: MainColors.lightblue,
    buttonColor: MainColors.blueTextColor,
  ),
];
