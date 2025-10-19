import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/context.dart';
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
  final int programId;

  const TestAndDelivery({super.key, required this.programId});

  @override
  State<TestAndDelivery> createState() => _TestAndDeliveryState();
}

class _TestAndDeliveryState extends State<TestAndDelivery>
    with SingleTickerProviderStateMixin {
  late TestsAndDeliveryCubit cubit;

  @override
  void initState() {
    cubit = TestsAndDeliveryCubit.get(context);
    cubit.initControler(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // var cubit =
    return Column(
      children: [
        2.ph,
        BlocBuilder<TestsAndDeliveryCubit, TestsAndDeliveryState>(
          builder: (context, state) {
            return TestAndDeliveryTabBar(cubit: cubit);
          },
        ),
        23.ph,
        StudentStats(
          horizontalPadding: 0,
          onSecondItemTap: cubit.controller.index == 1
              ? () => Navigator.pushNamed(
                  context,
                  RoutePaths.chooseStudentDelivery,
                )
              : () {},
        ),
        16.ph,
        //! body is here
        BlocBuilder(
          bloc: cubit,
          builder: (context, state) {
            return Expanded(child: cubit.body[cubit.controller.index]);
          },
        ),

        8.ph,
        BlocBuilder(
          bloc: cubit,
          builder: (context, state) {
            return Align(
              alignment: Alignment.bottomCenter,
              child: CustomElevatedButton(
                width: cubit.controller.index == 1 ? 240.w : 188.w,
                height: 39.h,
                text: "",
                radius: 32.r,
                onPressed: cubit.controller.index == 0
                    ? () {
                        Navigator.pushNamed(
                          context,
                          RoutePaths.createNewTestPath,
                          arguments: widget.programId,
                        );
                      }
                    : () {
                        // Navigator.pushNamed(
                        //   context,
                        //   RoutePaths.createNewDeliveryPath,
                        // );
                      },
                color: MainColors.primaryLight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      MyImages.folderAdd,
                      colorFilter: ColorFilter.mode(
                        MainColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                    8.pw,
                    Text(
                      cubit.controller.index == 0
                          ? context.loc!.createNewTest
                          : context.loc!.createNewDelivery,
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 15,
                        color: MainColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        8.ph,
      ],
    );
  }
}
