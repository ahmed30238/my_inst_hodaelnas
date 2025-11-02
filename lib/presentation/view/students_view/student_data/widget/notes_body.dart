import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/notes_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../../../../core/helper_methods/helper_methods.dart';
import '../../../../../domain/entities/get_user_feedback_entities.dart';

class NotesBodyWidget extends StatelessWidget {
  final GeneralFeedbacksListEntities? getUserFeedbackEntities;
  final StudentsCubit cubit;
  final ScrollController scrollController;

  const NotesBodyWidget({
    super.key,
    this.getUserFeedbackEntities,
    required this.cubit,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;

    if (getUserFeedbackEntities?.data?.isEmpty == true) {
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
              style: MainTextStyle.boldTextStyle(
                fontSize: 16,
              ).copyWith(color: MainColors.onPrimary),
            ),
          ),
        ],
      );
    }

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: getUserFeedbackEntities?.data?.length ?? 0,
      itemBuilder: (context, index) {
        final note = getUserFeedbackEntities?.data?[index];
        return NotesItem(
          // index: index,
          date: formatDateToYearMonthDay(
            note?.date ?? DateTime.now(),
          ).substring(0, 11),
          feedback: note?.feedback ?? "",
          instructor: note?.instructor ?? "",
          onTap: () {
            cubit.makeFeedbackRead(index);
          },
          id: index,
          isRead: cubit.isReadNote[index],
        );
      },
      separatorBuilder: (context, index) => const SeparatedWidget(),
    );
  }
}
