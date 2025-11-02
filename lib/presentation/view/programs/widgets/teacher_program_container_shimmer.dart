import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TeacherProgramContainerShimmer extends StatelessWidget {
  const TeacherProgramContainerShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 3.r,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      borderRadius: BorderRadius.circular(16.r),
      color: MainColors.background,
      child: Container(
        height: 146.h,
        width: 343.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(width: 1.w, color: MainColors.outline),
        ),
        child: Column(
          children: [
            // 20.ph, //image top padding
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: SizedBox(
                height: 60.h,
                child: Row(
                  children: [
                    // 12.ph,
                    Container(
                      clipBehavior: Clip.antiAliasWithSaveLayer,
                      width: 48.w,
                      height: 32.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        border: Border.all(
                          strokeAlign: BorderSide.strokeAlignCenter,
                          width: 0,
                          color: MainColors.transparent,
                        ),
                        borderRadius: 8.cr,
                      ),
                      child: const ShimmerWidget(),
                    ),
                    8.pw,
                    SizedBox(
                      height: 21.h,
                      width: 100.w,
                      child: const ShimmerWidget(),
                    ),
                  ],
                ),
              ),
            ),
            Divider(thickness: 1, color: MainColors.surfaceVariant),
            SizedBox(
              height: 60.h,
              child: Row(
                children: List.generate(
                  3,
                  (index) => Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 70.w,
                          height: 21.h,
                          child: const ShimmerWidget(),
                        ),
                        4.ph,
                        index == 2
                            ? SizedBox(
                                width: 65.w,
                                height: 26.h,
                                child: const ShimmerWidget(),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 25.h,
                                    width: 25.w,
                                    child: const ShimmerWidget(),
                                  ),
                                  4.pw,
                                  SizedBox(
                                    width: 80.w,
                                    height: 21.h,
                                    child: const ShimmerWidget(),
                                  ),
                                ],
                              ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            4.ph,
          ],
        ),
      ),
    );
  }
}
