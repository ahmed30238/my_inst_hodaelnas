import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';

class StudentTest extends StatelessWidget {
  const StudentTest({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => const TestAndDeliveryScreenContainer(
        containerChild: TestContainerContentWidget(
          titleText: "titleText",
          status: "",
        ),
      ),
      itemCount: 4,
      separatorBuilder: (context, index) => 16.ph,
    );
  }
}
