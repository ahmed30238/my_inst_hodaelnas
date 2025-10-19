import 'package:eazifly/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';

import '../../../../../domain/entities/general_entities/taps_entities/quiz_entities.dart';

class StudentTest extends StatelessWidget {
  final GeneralQuizzesListEntity? model;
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
      itemBuilder: (context, index) {
        final quiz = list?[index];
        return TestAndDeliveryScreenContainer(
        onTap: () => Navigator.pushNamed(
          context,
          RoutePaths.examViewPath,
          arguments: {
            "quizId": list?[index].id,
          },
        ),
        containerChild: TestContainerContentWidget(
          finishedStudentCount: "",
          finishedStudentImages: const [],
          studentImages: const [],
          titleText: quiz?.title ?? "no quiz title yet",
          status: "${quiz?.programId ?? ""}",
          studentCount: "0", //"${list[index].students?.length ?? 0}",
        ),
      );
      },
      itemCount: list?.length ?? 0,
      separatorBuilder: (context, index) => 16.ph,
    );
  }
}
