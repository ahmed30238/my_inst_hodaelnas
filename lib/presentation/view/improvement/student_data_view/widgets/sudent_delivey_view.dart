import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/delivery_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';

class StudentDeliveries extends StatefulWidget {
  const StudentDeliveries({super.key});

  @override
  State<StudentDeliveries> createState() => _StudentDeliveriesState();
}

class _StudentDeliveriesState extends State<StudentDeliveries> {
  @override
  void initState() {
    TestsAndDeliveryCubit.get(context).getUserAssignemt();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = TestsAndDeliveryCubit.get(context);
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => const TestAndDeliveryScreenContainer(
        containerChild: DeliveryContainerContentWidget(
          status: "s",
          studentName: "اسم الطالب",
          // numberOfQuestion: "",
          // numberofStudents: "",
          titleText: "",
        ),
      ),
      itemCount: cubit.getUserAssignmentEntities?.data?.length ?? 0,
      separatorBuilder: (context, index) => 16.ph,
    );
  }
}
