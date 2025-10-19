import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../controller/create_new_test/create_new_test_cubit.dart';

class ProgramBottomSheetItem extends StatelessWidget {
  final CreateNewTestCubit cubit;

  const ProgramBottomSheetItem({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    // var cubit = .get(context);
    var model = ProgramsCubit.get(context).getProgramEntities?.data;
    return Container(
      decoration: BoxDecoration(borderRadius: 16.cr),
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
        itemBuilder: (context, index) => InkWell(
          onTap: () {
            final item = model?[index];
            int programId = item?.id ?? -1;
            cubit.updateProgramId(programId);
            cubit.updateProgramTitle(item?.title ?? "");
            back(context);
          },
          child: SizedBox(
            // height: 40.h,
            child: ListTile(
              // leading: Container(
              //   width: 56.w,
              //   height: 40.h,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(15.r),
              //     image: DecorationImage(
              //       fit: BoxFit.cover,
              //       image: AssetImage(
              //         model?[index].image??"",
              //       ),
              //     ),
              //   ),
              // ),
              title: Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: Text(
                  model?[index].title ?? "",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.onSecondary,
                  ),
                ),
              ),
              horizontalTitleGap: 8.w,
              contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              minTileHeight: 0.h,
              minVerticalPadding: 0.h,
            ),
          ),
        ),
        separatorBuilder: (context, index) => 32.ph,
        itemCount: model?.length ?? 0,
      ),
    );
  }
}
