import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ViewAllStudents extends StatelessWidget {
  const ViewAllStudents({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leadingCustomWidth: 80.w,
        mainTitle: "الرياضيات للصف السادس الإبتدائي",
        leadingText: "عودة",
        isCenterTitle: true,
        onLeadinTap: () => back(context),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          16.ph,
          CustomTextFormField(
            prefixIconWidget: const PrefixSearchFormField(),
            controller: TextEditingController(),
            suffixIconWidget: const SuffixMenuFormField(),
            hintText: "أكتب للبحث",
          ),
          20.ph,
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => StudentItem(
              age: "2",
              image: "",
              name: "ah",
              nextDate: " dfgd",
            ),
            separatorBuilder: (context, index) => 8.ph,
            itemCount: 8,
          ),
        ],
      ),
    );
  }
}

class StudentItem extends StatelessWidget {
  final String name;
  final String image;
  final String age;
  final String nextDate;
  const StudentItem({
    super.key,
    required this.name,
    required this.image,
    required this.age,
    required this.nextDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 77.h,
      width: 343.w,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: MainColors.veryLightGrayFormField,
        borderRadius: 16.cr,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AvatarWidget(
            image: image,
          ),
          8.pw,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                ),
              ),
              8.ph,
              Text(
                age,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
                  color: MainColors.grayTextColors,
                ),
              ),
            ],
          ),
          const Spacer(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "المحاضرة القادمة",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
                  color: MainColors.grayTextColors,
                ),
              ),
              8.ph,
              Text(
                nextDate,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AvatarWidget extends StatelessWidget {
  final String image;
  const AvatarWidget({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return AvatarImage(
      height: 40.h,
      imageUrl: image,
      width: 40.w,
      shape: BoxShape.circle,
    );
  }
}// todo