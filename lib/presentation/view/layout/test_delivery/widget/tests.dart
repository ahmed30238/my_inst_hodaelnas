import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_state.dart';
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
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    TestsAndDeliveryCubit.get(context).getHomeQuizzes();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // Load more when user is 200px from bottom
      TestsAndDeliveryCubit.get(context).loadMoreQuizzes();
    }
  }

  @override
  Widget build(BuildContext context) {
    TestsAndDeliveryCubit cubit = TestsAndDeliveryCubit.get(context);

    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) {
        if (cubit.getQuizzesLoader) {
          return SizedBox(
            height: 600.h,
            child: ListView.separated(
              itemBuilder: (context, index) =>
                  const TestAndDeliveryScreenContainerShimmer(),
              separatorBuilder: (context, index) => 10.ph,
              itemCount: 4,
            ),
          );
        }

        if (state is GetHomeQuizzesErrorState) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(state.errorMessage),
                ElevatedButton(
                  onPressed: () => cubit.refreshQuizzes(),
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          );
        }

        if (cubit.allQuizzes.isEmpty) {
          return const Center(
            child: Text('لا توجد اختبارات متاحة'),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            cubit.refreshQuizzes();
          },
          child: ListView.separated(
            controller: _scrollController,
            shrinkWrap: true,
            physics: const AlwaysScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              // Show quiz item
              if (index < cubit.allQuizzes.length) {
                var finishedStudentList = cubit.allQuizzes[index].students
                    ?.where(
                      (element) => element.quizStatus != "pending",
                    )
                    .toList();
                var quiz = cubit.allQuizzes[index];
                return InkWell(
                  onTap: () {
                    if (mounted) {
                      Navigator.pushNamed(
                        arguments: {"quizId": quiz.id},
                        context,
                        RoutePaths.examViewPath,
                      );
                    }
                  },
                  child: TestAndDeliveryScreenContainer(
                    containerChild: TestContainerContentWidget(
                      finishedStudentCount:
                          finishedStudentList?.length.toString() ?? "0",
                      finishedStudentImages: finishedStudentList
                              ?.map((e) => e.image ?? "")
                              .toList() ??
                          [],
                      studentImages:
                          quiz.students?.map((e) => e.image ?? "").toList() ??
                              [],
                      status: quiz.status ?? "",
                      titleText: quiz.title ?? "no title yet",
                      studentCount: quiz.students?.length.toString() ?? "0",
                    ),
                  ),
                );
              }

              // Show loading indicator at bottom
              if (cubit.isLoadingMore) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              // Show "no more data" message
              // if (!cubit.hasMoreData) {
              //   return const Padding(
              //     padding: EdgeInsets.all(16.0),
              //     child: Center(
              //       child: Text('لا توجد المزيد من الاختبارات'),
              //     ),
              //   );
              // }

              return const SizedBox.shrink();
            },
            itemCount: cubit.allQuizzes.length +
                (cubit.isLoadingMore || !cubit.hasMoreData ? 1 : 0),
            separatorBuilder: (context, index) => 10.ph,
          ),
        );
      },
    );
  }
}
