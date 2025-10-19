import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:flutter/material.dart';

List<String> textList(BuildContext context) {
  final lang = context.loc!;
  return [
    lang.currentLecture,   // المحاضرة الحالية
    lang.students,         // الطلاب
    lang.programs,         // البرامج
    lang.statistics,       // الإحصائيات
  ];
}

List<String> iconsList = [
  MyImages.broadcasting,
  MyImages.personal,
  MyImages.bag,
  MyImages.statusUp,
];

List<String> lectureTextList(BuildContext context) {
  final lang = context.loc!;
  return [
    lang.lectureTime,     // موعد المحاضرة
    lang.lectureDuration, // مدة المحاضرة
    lang.students,        // الطلاب
  ];
}
