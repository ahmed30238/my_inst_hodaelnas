import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_state.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/student_stats.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestAndDelivery extends StatefulWidget {
  const TestAndDelivery({super.key});

  @override
  State<TestAndDelivery> createState() => _TestAndDeliveryState();
}

class _TestAndDeliveryState extends State<TestAndDelivery>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    TestsAndDeliveryCubit.get(context).controller = TabController(
        length: TestsAndDeliveryCubit.get(context).tabs.length, vsync: this)
      ..addListener(
        () {
          if (TestsAndDeliveryCubit.get(context).controller.indexIsChanging) {
            setState(() {});
          }
        },
      );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = TestsAndDeliveryCubit.get(context);
    return Column(
      children: [
        BlocBuilder<TestsAndDeliveryCubit, TestsAndDeliveryState>(
          builder: (context, state) {
            return Container(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              decoration: BoxDecoration(
                  color: const Color(0xffEAF0FD),
                  borderRadius: BorderRadius.circular(25.r)),
              height: 44.h,
              width: 343.w,
              child: TabBar(
                controller: cubit.controller,
                onTap: (value) {
                  cubit.controller.animateTo(value);
                  cubit.changeTapbarIndex(value);
                },
                dividerColor: Colors.transparent,
                unselectedLabelStyle: const TextStyle(color: Colors.black),
                labelColor: Colors.white,
                isScrollable: false,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
                indicatorColor: Colors.red,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  color: const Color(0xff2563EB),
                  borderRadius: BorderRadius.circular(25.r),
                ),
                tabs: [
                  Text(
                    "الاختبارات",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 15,
                      color: cubit.controller.index == 0
                          ? MainColors.white
                          : MainColors.blackText,
                    ),
                  ),
                  Text(
                    "التسليمات",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 15,
                      color: cubit.controller.index == 1
                          ? MainColors.white
                          : MainColors.blackText,
                    ),
                  ),
                ],
              ),
            );

            // return Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: List.generate(
            //     cubit.tabs.length,
            //     (index) {
            //       return InkWell(
            //         onTap: () {
            //           cubit.controller.animateTo(index);
            //           cubit.changeTapbarIndex(index);
            //         },
            //         child: TapItem(
            //           isSelected: cubit.tapbarIndex == index,
            //           tabs: cubit.tabs,
            //           index: index,
            //         ),
            //       );
            //     },
            //   ),
            // );
          },
        ),
        23.ph,
        const StudentStats(),
        16.ph,
        Expanded(
          child: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            controller: cubit.controller,
            children: List.generate(
              cubit.tabs.length,
              (index) {
                return ListView.separated(
                  itemBuilder: (context, index) =>
                      cubit.body[cubit.tapbarIndex],
                  separatorBuilder: (context, index) => 12.ph,
                  itemCount: 5,
                );
              },
            ),
          ),
          // child: SizedBox(
          //   height: 130.h,
          //   width: 375.w,
          //   child: ListView.separated(
          //     shrinkWrap: true,
          //     itemBuilder: (context, index) => cubit.body[cubit.tapbarIndex],
          //     separatorBuilder: (context, index) => 10.ph,
          //     itemCount: 5,
          //   ),
          // ),
        ),
      ],
    );
  }
}

class TapItem extends StatelessWidget {
  const TapItem({
    super.key,
    required this.tabs,
    required this.index,
    required this.isSelected,
  });

  final List<String> tabs;
  final int index;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(
          color: isSelected ? Colors.red : Colors.grey,
        ),
      ),
      child: Text(
        tabs[index],
        style: TextStyle(
          fontSize: 17,
          color: isSelected ? Colors.red : Colors.grey,
        ),
      ),
    );
  }
}
