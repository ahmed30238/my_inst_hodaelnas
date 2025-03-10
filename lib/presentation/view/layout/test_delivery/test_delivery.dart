import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_state.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/student_stats.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_and_delivery_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
            return TestAndDeliveryTabBar(cubit: cubit);
          },
        ),
        23.ph,
        SizedBox(
          height: 510.h,
          child: ListView(
            // physics: const BouncingScrollPhysics(),
            // shrinkWrap: true,
            children: [
              Expanded(
                child: Container(
                  constraints:
                      BoxConstraints(minHeight: 200.h, maxHeight: 1000.h),
                  // height: 1000.h,
                  child: TabBarView(
                    physics: const NeverScrollableScrollPhysics(),
                    controller: cubit.controller,
                    children: List.generate(
                      cubit.tabs.length,
                      (index) {
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                index == 0
                                    ? const StudentStats()
                                    : cubit.body[cubit.tapbarIndex],
                                // 16.ph,
                              ],
                            );
                          },
                          separatorBuilder: (context, index) => 12.ph,
                          itemCount: 6,
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        CustomElevatedButton(
          elevatedButtonWidth: 188.w,
          elevatedButtonheight: 39.h,
          text: "text",
          radius: 32.r,
          onPressed: () {
            Navigator.pushNamed(
              context,
              RoutePaths.createNewTestPath,
            );
          },
          color: MainColors.lightblue,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                MyImages.folderAdd,
                colorFilter: const ColorFilter.mode(
                  MainColors.blueTextColor,
                  BlendMode.srcIn,
                ),
              ),
              8.pw,
              Text(
                "إنشاء إختبار  جديد",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 15,
                  color: MainColors.blueTextColor,
                ),
              ),
            ],
          ),
        ),
        16.ph,
      ],
    );
  }
}
