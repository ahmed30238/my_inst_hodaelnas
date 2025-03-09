
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/improvement/widget/choose_teacher_program_bottom_sheet.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/model/persona_model.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
  Future<dynamic> studentDataTitleBottomSheet(BuildContext context) {
    return showModalSheet(
        context,
        isFixedSize: true,
        isDismissed: true,
        maxHeight: 341.h,
        minHeight: 341.h,
        widget: Container(
          width: double.infinity,
          height: 341.h,
          decoration: BoxDecoration(
            color: MainColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                24.ph,
                SizedBox(
                  height: 52.h,
                  child: ChooseAllCheckBox(
                    onChanged: (p0) {},
                    value: true,
                  ),
                ),
                ...List.generate(
                  3,
                  (index) => SizedBox(
                    height: 59.h,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: PersonaListTile(
                        radius: 16.r,
                        imageContainerHeight: 40.h,
                        model: model[1],
                    
                        // subTitleTextStyle: ,
                      ),
                    ),
                  ),
                ),
                16.ph,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: CustomElevatedButton(
                    text: "عرض",
                    color: MainColors.blueTextColor,
                    elevatedButtonheight: 48.h,
                    radius: 16.r,
                    elevatedButtonWidth: 311.w,
                    onPressed: () {},
                  ),
                ),
                24.ph,
              ],
            ),
          ),
        ),
      );
  }