import 'package:eazifly/core/images/my_images.dart';

class TeacherProgramDetailsModel {
  final String title;
  final String subTitle;
  final String icon;

  TeacherProgramDetailsModel({
    required this.title,
    required this.subTitle,
    required this.icon,
  });
}

var teacherProgramDetailsList = [
  TeacherProgramDetailsModel(
    title: "عدد الطلاب",
    subTitle: "19 طالب",
    icon: MyImages.peopleColored,
  ),
  TeacherProgramDetailsModel(
    title: "سعر الساعة ",
    subTitle: "120 ج.م",
    icon: MyImages.cash,
  ),
  TeacherProgramDetailsModel(
    title: "حالة البرنامج",
    subTitle: "subTitle",
    icon: MyImages.community,
  ),
];
