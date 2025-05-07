import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_and_delivery_screen_container_shimmer.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_container_content_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_deliver_container_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  @override
  void initState() {
    TestsAndDeliveryCubit.get(context).getHomeQuizzes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    TestsAndDeliveryCubit cubit = TestsAndDeliveryCubit.get(context);
    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) => cubit.getHomeQuizzesEntities != null
          ? ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                var quiz = cubit.getHomeQuizzesEntities?.data!;
                return InkWell(
                  onTap: () async {
                    await cubit.getQuiz(quizIndex: index);
                    if (mounted) {
                      Navigator.pushNamed(
                        arguments: cubit,
                        context,
                        RoutePaths.examViewPath,
                      );
                    }
                  },
                  child: TestAndDeliveryScreenContainer(
                    containerChild: TestContainerContentWidget(
                      status: quiz?[index].status ?? "",
                      titleText: quiz?[index].programTitle ?? "error",
                    ),
                  ),
                );
              },
              itemCount: cubit.getHomeQuizzesEntities?.data?.length ?? 0,
              separatorBuilder: (context, index) => 10.ph,
            )
          : SizedBox(
            height: 600.h,
            child: ListView.separated(
                itemBuilder: (context, index) =>
                    const TestAndDeliveryScreenContainerShimmer(),
                separatorBuilder: (context, index) => 10.ph,
                itemCount: 4,
              ),
          ),
    );
  }
}
