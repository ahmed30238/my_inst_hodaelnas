import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:eazifly/presentation/view/improvement/widget/dumy_data.dart';
import 'package:eazifly/presentation/view/improvement/widget/teacher_program_details_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TeacherProgramContainer extends StatelessWidget {
  final GetProgramEntities? model;
  final double? width;
  final VoidCallback onTap;
  final double? elevation;
  final int index;
  const TeacherProgramContainer({
    super.key,
    this.width,
    required this.onTap,
    this.elevation,
    this.model,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    var teacherProgramDetailsList = [
      TeacherProgramDetailsModel(
        title: "عدد الطلاب",
        subTitle: "${model?.data?[index].limitUsers} طالب",
        icon: MyImages.peopleColored,
      ),
      TeacherProgramDetailsModel(
        title: "سعر الساعة ",
        subTitle: "${model?.data?[index].currentSubscription} ج.م",
        icon: MyImages.cash,
      ),
      TeacherProgramDetailsModel(
        title: "حالة البرنامج",
        subTitle: "subTitle",
        icon: MyImages.community,
      ),
    ];
    var pogram = model?.data?[index];
    return InkWell(
      onTap: onTap,
      child: Material(
        elevation: elevation ?? 3.r,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        borderRadius: BorderRadius.circular(16.r),
        color: MainColors.white,
        child: Container(
          height: 146.h,
          width: width ?? 311.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              width: 1.w,
              color: MainColors.grayBorderColor,
            ),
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
                      AvatarImage(
                        imageUrl: pogram?.image,
                        height: 32.h,
                        width: 48.w,
                      ),
                      8.pw,
                      Text(
                        model?.data?[index].title ?? "",
                        style: MainTextStyle.boldTextStyle(
                          color: MainColors.blackText,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Divider(
                thickness: 1,
                color: MainColors.lightGray,
              ),
              SizedBox(
                height: 60.h,
                child: Row(
                  children: List.generate(
                    3,
                    (index) => TeacherProgramDetailsItem(
                      model: teacherProgramDetailsList[index],
                      dataModel: model,
                      listIndex: this.index,
                      index: index,
                    ),
                  ),
                ),
              ),
              4.ph,
            ],
          ),
        ),
      ),
    );
  }
}
