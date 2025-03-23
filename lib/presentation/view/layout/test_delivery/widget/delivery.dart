import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/delivery_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';

class DeliveryScreen extends StatelessWidget {
  const DeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => InkWell(
        onTap: (){
          Navigator.pushNamed(context, RoutePaths.homeworkEvaluationPath);
        },
        child: const TestAndDeliveryScreenContainer(
          containerChild: DeliveryContainerContentWidget(),
        ),
      ),
      itemCount: 5,
      separatorBuilder: (context, index) => 10.ph,
    );
  }
}
