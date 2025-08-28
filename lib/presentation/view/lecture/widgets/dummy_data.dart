import 'package:eazifly/core/extensions/context.dart';
import 'package:flutter/cupertino.dart';

List<String> lectureStatsTitle(BuildContext context) {
  final lang = context.loc!;
  return [lang.subscriptedStudents, lang.lectureTime, lang.lectureDuration];
}

var lectureStatsSubTitles = ["الطلاب المشتركين", "12: 30", "30 دقيقة"];
