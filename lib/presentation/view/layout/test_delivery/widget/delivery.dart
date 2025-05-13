import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/delivery_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_and_delivery_screen_container_shimmer.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({super.key});

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  @override
  void initState() {
    TestsAndDeliveryCubit.get(context).getUserAssignemt();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = TestsAndDeliveryCubit.get(context);

    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) => cubit.getUserAssignmentEntities != null
          ? ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                var datum = cubit.getUserAssignmentEntities?.data?[index];
                return InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                        context, RoutePaths.homeworkEvaluationPath);
                  },
                  child: TestAndDeliveryScreenContainer(
                    containerChild: DeliveryContainerContentWidget(
                      status: datum?.status ?? "",
                      titleText: datum?.title ?? "",
                      studentName: (datum?.numberOfUsers ?? 0) > 1
                          ? "${datum?.numberOfUsers} طلاب"
                          : "${datum?.userName}",
                    ),
                  ),
                );
              },
              itemCount: cubit.getUserAssignmentEntities?.data?.length ?? 0,
              separatorBuilder: (context, index) => 10.ph,
            )
          : SizedBox(
              height: 600.h,
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return const TestAndDeliveryScreenContainerShimmer();
                },
                itemCount: 4,
                separatorBuilder: (context, index) => 10.ph,
              ),
            ),
    );
  }
}
