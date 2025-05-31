import 'dart:developer';

import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/enums/task_deliver_status.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/get_student_assignment_entities.dart';
import 'package:eazifly/presentation/view/students_view/student_data/deliveries_body_widget_trailing.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class DeliveriesBodyWidget extends StatelessWidget {
  final GetStudentAssignmentEntities model;
  final double? separatorPadding;

  const DeliveriesBodyWidget({
    super.key,
    required this.model,
    this.separatorPadding,
  });

  @override
  Widget build(BuildContext context) {
    final assignments = model.data ?? [];

    if (assignments.isEmpty) {
      return Column(
        children: [
          LottieBuilder.asset(
            CustomAnimation.noData,
            height: 300.h,
            width: 300.w,
          ),
          Center(
            child: Text(
              "لا يوجد تسليمات",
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
      itemCount: assignments.length,
      itemBuilder: (context, index) {
        final item = assignments[index];
        return Column(
          children: [
            CustomListTile(
              onTap: () {
                log("tapped");
                // TODO: Add navigation logic here
              },
              title: item.title,
              subTitle: item.deadline?.toString().substring(0, 16),
              iconContainerColor: MainColors.white,
              trailing: DeliveriesBodyWidgetTrailing(
                state: index == 0
                    ? DeliverStatus.deliverDone
                    : index == 1
                        ? DeliverStatus.deliverUnderReview
                        : DeliverStatus.notDelivered,
                isDelivered: index == 0,
              ),
              icon: MyImages.drawerSett,
            ),
            if (index == assignments.length - 1) SizedBox(height: 16.h),
          ],
        );
      },
      separatorBuilder: (context, index) {
        final hasNote =
            assignments[index].studenAssignment?[index].instructorNote != null;
        return SeparatedWidget(
          isThereNotes: hasNote,
        );
      },
    );
  }
}
