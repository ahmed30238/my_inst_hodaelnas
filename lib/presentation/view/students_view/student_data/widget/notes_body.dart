import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/notes_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
class NotesBodyWidget extends StatelessWidget {
  final GetUserFeedbackEntities model;
  final List<bool> isReadList;
  final void Function(int index) onTap;

  const NotesBodyWidget({
    super.key,
    required this.model,
    required this.isReadList,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final notes = model.data ?? [];

    if (notes.isEmpty) {
      return Column(
        children: [
          LottieBuilder.asset(
            CustomAnimation.noData,
            height: 300.h,
            width: 300.w,
          ),
          Center(
            child: Text(
              "لا يوجد ملاحظات",
              style: MainTextStyle.boldTextStyle(fontSize: 16).copyWith(
                color: MainColors.black,
              ),
            ),
          ),
        ],
      );
    }

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: notes.length,
      itemBuilder: (context, index) => NotesItem(
        index: index,
        model: model,
        onTap: () => onTap(index),
        id: index,
        isRead: isReadList[index],
      ),
      separatorBuilder: (context, index) => const SeparatedWidget(),
    );
  }
}
