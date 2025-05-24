import 'package:eazifly/core/component/horizntal_divider.dart';
import 'package:eazifly/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly/core/enums/student_success_status.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body_training.dart';
import 'package:flutter/material.dart';

class ExamBodyWidget extends StatelessWidget {
  const ExamBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = StudentsCubit.get(context);

    return cubit.getUserQuizzesEntities!.data!.isEmpty
        ? const NoDataAnimatedImageWidget(
            message: 'No data available',
          )
        : ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) => CustomListTile(
              onTap: () {},
              iconContainerColor: MainColors.white,
              title: cubit.getUserQuizzesEntities?.data?[index].level,
              subTitle: cubit
                      .getUserQuizzesEntities?.data?[index].numberOfQuestions ??
                  "",
              trailing: ExamBodyCustomTrailing(
                status: StudentStatus.acceptable,
                // status: cubit?.getUserQuizzesEntities?.data?[index]?.status??"",
                isNewStudent: index == 0 ? true : false,
              ),
              icon: MyImages.drawerSett,
            ),
            separatorBuilder: (context, index) => Column(
              children: [
                const CustomHorizontalDivider(
                  thickness: 1,
                ),
                10.ph,
              ],
            ),
            itemCount: cubit.getUserQuizzesEntities?.data?.length ?? 0,
          );
  }
}
