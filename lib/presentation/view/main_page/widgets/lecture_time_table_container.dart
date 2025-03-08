import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/main_page/widgets/dummy_data.dart';
import 'package:eazifly/presentation/view/main_page/widgets/nested_avatar_item.dart';
import 'package:eazifly/presentation/view/main_page/widgets/upper_lecture_timetable_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureTimeTableContainer extends StatelessWidget {
  final int index;

  const LectureTimeTableContainer({
    required this.index,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        20.pw,
        Text(
          "12pm",
          style: MainTextStyle.boldTextStyle(fontSize: 12),
        ),
        4.pw,
        Container(
          height: 98.h,
          width: 3.w,
          color: changeLectureTypeCases(index).lineColor,
        ),
        Container(
          height: index == 0 ? 114.h : 98.h,
          width: 305.w,
          decoration: BoxDecoration(
            color: changeLectureTypeCases(index).containerColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.r),
              bottomLeft: Radius.circular(10.r),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UpperLectureTimeTablePartItem(
                index: index,
              ),
              8.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  lecturetextList.length,
                  (index) => Column(
                    children: [
                      Text(
                        lecturetextList[index],
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 11,
                          color: MainColors.grayTextColors,
                        ),
                      ),
                      3.6.ph,
                      index == 2
                          ? Row(
                              children: [
                                SizedBox(
                                  width: 52.w,
                                  height: 24.h,
                                  child: Stack(
                                    children: List.generate(
                                      3,
                                      (index) => PositionedItem(
                                        padding: 15.w * index.toDouble(),
                                      ),
                                    ),
                                  ),
                                ),
                                3.pw,
                                Text(
                                  "9+",
                                  style: MainTextStyle.boldTextStyle(
                                    fontSize: 16,
                                    color: MainColors.blueMoreTextColor,
                                  ),
                                ),
                              ],
                            )
                          : Text(
                              lectureDetailsList[index],
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 12,
                              ),
                            ),
                    ],
                  ),
                ),
              ),
              10.ph,
            ],
          ),
        ),
       
      ],
    );
  }
}
