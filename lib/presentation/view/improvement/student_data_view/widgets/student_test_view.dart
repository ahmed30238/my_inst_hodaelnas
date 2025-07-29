import 'package:eazifly/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/domain/entities/get_program_quizzes_using_program_id_entities.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';

class StudentTest extends StatelessWidget {
  final GetProgramQuizzesUsingProgramIdEntities? model;
  const StudentTest({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    var list = model?.data;
    if (list?.isEmpty == true) {
      return const NoDataAnimatedImageWidget(
        message: "لا يوجد امتحانات",
      );
    }
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => TestAndDeliveryScreenContainer(
        onTap: () => Navigator.pushNamed(
          context,
          RoutePaths.examViewPath,
          arguments: {
            "quizId": list?[index].id,
          },
        ),
        containerChild: TestContainerContentWidget(
          finishedStudentCount: "0",
          finishedStudentImages: const [],
          studentImages: const [],
          titleText: list?[index].title ?? "no quiz title yet",
          status: "${list?[index].programId ?? ""}",
          studentCount: "0", //"${list[index].students?.length ?? 0}",
        ),
      ),
      itemCount: list?.length ?? 0,
      separatorBuilder: (context, index) => 16.ph,
    );
  }
}
