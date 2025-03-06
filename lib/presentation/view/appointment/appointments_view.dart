import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:eazifly/presentation/view/notification/widgets/notification_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentView extends StatelessWidget {
  const AppointmentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              16.ph,
              CustomTextFormField(
                hintText: "أكتب للبحث",
                prefixIconWidget: const PrefixSearchFormField(),
                suffixIconWidget: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17.w),
                  child: SvgPicture.asset(
                    MyImages.menu,
                  ),
                ),
              ),
              12.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const ArrowsForwardAndBackward(),
                  TextedContainer(
                    radius: 16.r,
                    width: 86.w,
                    height: 28.h,
                    text: "عرض اليوم",
                  ),
                ],
              ),
              12.ph,
              SizedBox(
                height: 52.h,
                width: 340.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 340.w,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) => CalenderTimeTableItem(
                          isSelected: index == 3,
                        ),
                        separatorBuilder: (context, index) => 4.pw,
                        itemCount: 7,
                      ),
                    ),
                  ],
                ),
              ),
              12.ph,
            ],
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => LectureTimeTableContainer(
                index: index,
              ),
              separatorBuilder: (context, index) => 8.ph,
              itemCount: 6,
            ),
          ),
        ],
      ),
    );
  }
}

class CalenderTimeTableItem extends StatelessWidget {
  final bool isSelected;
  const CalenderTimeTableItem({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.h,
      width: 49.w,
      decoration: BoxDecoration(
          color:
              isSelected ? MainColors.lightblue : MainColors.transparentColor,
          borderRadius: BorderRadius.circular(8.r)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "سبت",
            style: GoogleFonts.tajawal().copyWith(
              fontSize: 11,
              color:
                  isSelected ? MainColors.blueTextColor : MainColors.blackText,
              fontWeight: FontWeight.w700,
            ),
          ),
          2.ph,
          Text(
            "22",
            style: GoogleFonts.tajawal().copyWith(
              fontSize: 14,
              color:
                  isSelected ? MainColors.blueTextColor : MainColors.blackText,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class ArrowsForwardAndBackward extends StatelessWidget {
  const ArrowsForwardAndBackward({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          height: 28.h,
          width: 44.w,
          child: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.arrow_back_ios_sharp,
              color: MainColors.blueMoreTextColor,
            ),
          ),
        ),
        8.pw,
        SizedBox(
          height: 28.h,
          width: 44.w,
          child: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.arrow_forward_ios_sharp,
              color: MainColors.blueMoreTextColor,
            ),
          ),
        ),
      ],
    );
  }
}
