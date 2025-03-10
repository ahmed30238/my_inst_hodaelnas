import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
      
        TestAndDeliveryScreenContainer(
          containerChild: TestContainerContentWidget(
            titleText: "إمتحان الصف  السادس الإبتدائي",
          ),
        ),
      ],
    );
  }
}
