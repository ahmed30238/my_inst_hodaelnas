import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomStepper extends StatelessWidget {
  const CustomStepper({
    super.key,
    required this.cubit,
  });

  final CreateNewTestCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(
        4,
        (index) {
          // var myIndex = 4;
          return Container(
            width: 80.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: cubit.stepperIndex >= index
                  ? MainColors.blackText
                  : MainColors.lightGray,
              borderRadius: BorderRadius.circular(4.r),
            ),
          );
        },
      ),
    );
  }
}
