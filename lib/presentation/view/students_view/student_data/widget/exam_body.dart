import 'package:eazifly/core/component/horizntal_divider.dart';
import 'package:eazifly/core/enums/student_success_status.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body_training.dart';
import 'package:flutter/material.dart';

class ExamBodyWidget extends StatelessWidget {
  const ExamBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => CustomListTile(
        iconContainerColor: MainColors.white,
        title: "trailing",
        subTitle: "sub title",
        trailing: ExamBodyCustomTrailing(
          status: index == 0
              ? StudentStatus.newStudent
              : index == 1
                  ? StudentStatus.successful
                  : index == 2
                      ? StudentStatus.acceptable
                      : StudentStatus.failed,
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
      itemCount: 4,
    );
  }
}
