import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/notes_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class NotesBodyWidget extends StatelessWidget {
  // final GetUserFeedbackEntities model;
  final List<bool> isReadList;
  final List<String> instructor;
  final List<String> feedback;
  final List<String> date;
  final int listLength;

  final void Function(int index) onTap;

  const NotesBodyWidget({
    super.key,
    // required this.model,
    required this.isReadList,
    required this.instructor,
    required this.feedback,
    required this.date,
    required this.onTap,
    required this.listLength,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    // final notes = model.data ?? [];

    if (listLength == 0) {
      return Column(
        children: [
          LottieBuilder.asset(
            CustomAnimation.noData,
            height: 300.h,
            width: 300.w,
          ),
          Center(
            child: Text(
              lang.noNotes,
              style: MainTextStyle.boldTextStyle(fontSize: 16).copyWith(
                color: MainColors.onPrimary,
              ),
            ),
          ),
        ],
      );
    }

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: listLength,
      itemBuilder: (context, index) => NotesItem(
        // index: index,
        date: date[index],
        feedback: feedback[index],
        instructor: instructor[index],
        onTap: () => onTap(index),
        id: index,
        isRead: isReadList[index],
      ),
      separatorBuilder: (context, index) => const SeparatedWidget(),
    );
  }
}