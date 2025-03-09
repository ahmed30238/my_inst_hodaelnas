import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/delivery_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';

class StudentDeliveries extends StatelessWidget {
  const StudentDeliveries({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => const TestAndDeliveryScreenContainer(
        containerChild: DeliveryContainerContentWidget(),
      ),
      itemCount: 4,
      separatorBuilder: (context, index) => 16.ph,
    );
  }
}