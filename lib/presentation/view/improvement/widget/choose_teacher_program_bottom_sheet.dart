import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_cubit.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_state.dart';
import 'package:eazifly/presentation/view/improvement/widget/checked_box_teacher_program_container.dart';
import 'package:eazifly/presentation/view/improvement/widget/adaptive_checkbox.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChooseTeacherProgramBottomSheet extends StatelessWidget {
  const ChooseTeacherProgramBottomSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheetDesign(
      widget: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          // padding: EdgeInsets.symmetric(horizontal: 16.w),
          children: [
            24.ph,
            Align(
              alignment: Alignment.topCenter,
              child: Text(
                'أختر برنامج المعلم',
                style: MainTextStyle.boldTextStyle(
                  color: MainColors.blackText,
                  fontSize: 16,
                ),
              ),
            ),
            Row(
              children: [
                BlocBuilder<ImprovementCubit, ImprovementState>(
                  builder: (context, state) {
                    var cubit = ImprovementCubit.get(context);
                    return AdaptiveCheckBox(
                      onChanged: (p0) {
                        cubit.changeCheckBoxVal();
                      },
                      value: cubit.checked,
                    );
                  },
                ),
                Text(
                  'إختيار الكل',
                  style: MainTextStyle.boldTextStyle(
                    color: MainColors.blackText,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            18.ph,
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) =>
                    const CheckedBoxTeacherProgramContainer(),
                itemCount: 4,
                separatorBuilder: (context, index) => 12.ph,
              ),
            ),
            20.ph,
            CustomElevatedButton(
              color: MainColors.blueTextColor,
              radius: 16.r,
              text: "عرض",
              onPressed: () {
                Navigator.pushNamed(context, RoutePaths.studentDataViewPath);
              },
            ),
            48.ph,
          ],
        ),
      ),
    );
  }
}
