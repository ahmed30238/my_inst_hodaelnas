import 'dart:developer';

import 'package:eazifly/core/enums/task_deliver_status.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/deliveries_body_widget_trailing.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';

class DeliveriesBodyWidget extends StatelessWidget {
  const DeliveriesBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = StudentsCubit.get(context);
    var assignment = cubit.getStudentAssignmentEntities?.data;

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => CustomListTile(
        onTap: () {
          log("tapped");
        //   Navigator.pushNamed(
        //   context,
        //   RoutePaths.homeworkEvaluationPath,
        //   arguments: TestsAndDeliveryCubit.get(context),
        // );
        },
        title: cubit.getStudentAssignmentEntities?.data?[index].title,
        subTitle: cubit.getStudentAssignmentEntities?.data?[index].deadline
            ?.toString()
            .substring(0, 16),
        iconContainerColor: MainColors.white,
        trailing: DeliveriesBodyWidgetTrailing(
          state: index == 0
              ? DeliverStatus.deliverDone
              : index == 1
                  ? DeliverStatus.deliverUnderReview
                  : DeliverStatus.notDelivered,
          isDelivered: index == 0 ? true : false,
        ),
        icon: MyImages.drawerSett,
      ),
      separatorBuilder: (context, index) => SeparatedWidget(
        isThereNotes:
            assignment?[index].studenAssignment?[index].instructorNote != null,
      ),
      itemCount: cubit.getStudentAssignmentEntities?.data?.length ?? 0,
    );
  }
}
