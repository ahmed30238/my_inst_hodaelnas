import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => InkWell(
        onTap: () {
          Navigator.pushNamed(context, RoutePaths.examViewPath);
        },
        child: const TestAndDeliveryScreenContainer(
          containerChild: TestContainerContentWidget(
            status: "",
            titleText: "إمتحان الصف  السادس الإبتدائي",
          ),
        ),
      ),
      itemCount: 5,
      separatorBuilder: (context, index) => 10.ph,
    );
  }
}
