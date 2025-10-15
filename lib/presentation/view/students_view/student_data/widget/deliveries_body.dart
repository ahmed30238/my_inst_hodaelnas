import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/enums/task_deliver_status.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/students_view/student_data/deliveries_body_widget_trailing.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import '../../../../../core/routes/paths.dart';
import '../../../../../data/models/user/get_student_assignment_model.dart';
import '../../../../../domain/entities/get_student_assignment_entities.dart';
import 'package:collection/collection.dart';

import '../../../../controller/test_delivery/tests_and_delivery_cubit.dart';

class DeliveriesBodyWidget extends StatelessWidget {
  final GetAssignmentsTapsEntity? data;

  final double? separatorPadding;
  final int? userId;
  final ScrollController scrollController;



  const DeliveriesBodyWidget({
    super.key,
    this.userId,
    this.separatorPadding,
    required this.scrollController,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    if (data?.data?.isEmpty == true) {
      return Column(
        children: [
          LottieBuilder.asset(
            CustomAnimation.noData,
            height: 300.h,
            width: 300.w,
          ),
          Center(
            child: Text(
              lang.noDeliveries,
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
      itemCount: data?.data?.length ?? 0,
      itemBuilder: (context, index) {
        final studentData = getStudent(index, data, userId ?? 0);
        final text = data?.data?[index].text ?? "";

        return Column(
          children: [
            CustomListTile(
              onTap: () =>         Navigator.pushNamed(
                context,
                RoutePaths.homeworkEvaluationPath,
                arguments: {
                  "cubit":  context.read<TestsAndDeliveryCubit>(),
                  "assignmentId": data?.data?[index].id ?? 0,
                },
              ),
              title: data?.data?[index].title,
              subTitle: text.length > 16 ? "${text.substring(0, 16)}..." : text,
              iconContainerColor: MainColors.background,
              trailing: DeliveriesBodyWidgetTrailing(
                state: studentData?.status?.toString() ?? "",
                isDelivered:
                    DeliverStatus.deliverDone.requestValue ==
                    studentData?.status,
                fullMark: studentData?.mark?.toString() ?? "",
                studentMark: studentData?.mark?.toString() ?? "",
              ),
              icon: MyImages.drawerSett,
            ),
            if (index == (data?.data?.length ?? 0) - 1) SizedBox(height: 16.h),
          ],
        );
      },
      separatorBuilder: (context, index) {
        final studentData = getStudent(index, data, userId ?? 0);

        return SeparatedWidget(
          isThereNotes: studentData?.instructorNote != null,
        );
      },
    );
  }
}

GetAssignmentsTapsStudenAssignment? getStudent(
  int index,
  GetAssignmentsTapsEntity? data,
  int userId,
) {
  return data?.data?[index].studenAssignment?.firstWhereOrNull(
    (element) => int.tryParse(element.userId ?? "") == userId,
  );
}
