import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';

class StudentTest extends StatelessWidget {
  final dynamic model;
  const StudentTest({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    var list = model.data;
    return ListView.separated(     
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => TestAndDeliveryScreenContainer(
        containerChild: TestContainerContentWidget(
          finishedStudentCount: "4",
          finishedStudentImages: [],
          studentImages: [],
          titleText: "${list?[index].title ?? "no quiz title yet"}",
          status: "${list[index].programId ?? ""}",
          studentCount: "4",//"${list[index].students?.length ?? 0}",
        ),
      ),
      itemCount: list?.length ?? 0,
      separatorBuilder: (context, index) => 16.ph,
    );
  }
}
