import 'package:eazifly/presentation/view/layout/test_delivery/widget/delivery_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryScreen extends StatelessWidget {
  const DeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: const TestAndDeliveryScreenContainer(
        containerChild: DeliveryContainerContentWidget(),
      ),
    );
  }
}

