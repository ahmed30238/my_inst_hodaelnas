import 'dart:developer';

import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/presentation/view/main_page/widgets/dummy_data.dart';
import 'package:eazifly/presentation/view/main_page/widgets/nested_avatar_item.dart';
import 'package:eazifly/presentation/view/main_page/widgets/upper_lecture_timetable_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureTimeTableContainer extends StatelessWidget {
  final int itemCount;
  final GetMySessionsEntity model;
  final VoidCallback? onTap;

  const LectureTimeTableContainer({
    required this.itemCount,
    required this.model,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    List<String> lectureDetailsList = [
      "${model.data?[itemCount].sessionTime?.substring(0, 5)}",
      "${model.data![itemCount].duration} دقيقة",
      "+9",
    ];
    return GestureDetector(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          20.pw,
          Text(
            "${model.data?[itemCount].sessionTime?.substring(0, 5)}",
            style: MainTextStyle.boldTextStyle(fontSize: 12),
          ),
          4.pw,
          Container(
            height: 98.h,
            width: 3.w,
            color: changeLectureTypeCases(
              model.data![itemCount].status?.key ?? "",
              model.data![itemCount].status?.label ?? "",
            ).lineColor,
          ),
          Container(
            height: model.data![itemCount].status?.key == "started"
                ? 114.h
                : 98.h,
            width: 305.w,
            decoration: BoxDecoration(
              color: changeLectureTypeCases(
                model.data![itemCount].status?.key ?? "",
                model.data![itemCount].status?.key ?? "",
              ).containerColor,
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
                  statusLabel: model.data?[itemCount].status?.label ?? "",
                  onButtonTap: () {
                    var state = model.data?[itemCount].status?.key ?? "";
                    if (state == LectureStatesEnum.started.requestValue) {
                      openUrl(model.data?[itemCount].meetingUrl ?? "");
                    } else if (state == LectureStatesEnum.ended.requestValue) {
                      Navigator.pushNamed(
                        context,
                        RoutePaths.lectureReportView,
                        arguments: {
                          "programId": int.tryParse(
                            model.data?[itemCount].programId ?? "0",
                          ),
                          "sessionId": model.data?[itemCount].id ?? 0,
                          "userId":
                              model.data?[itemCount].users?.first.id ??
                              0, // TODO
                        },
                      );
                    } else {
                      log("tapped");
                    }
                  },
                  index: itemCount,
                  state: model.data?[itemCount].status?.key ?? "",
                  title: model.data?[itemCount].programTitle ?? "",
                ),
                8.ph,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(
                    lectureTextList(context).length,
                    (index) => Column(
                      children: [
                        Text(
                          lectureTextList(context)[index],
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 11,
                            color: MainColors.onSurfaceSecondary,
                          ),
                        ),
                        3.6.ph,
                        index == 2
                            ? Row(
                                children: [
                                  SizedBox(
                                    width: 52.w,
                                    height: 24.h,
                                    child: Builder(
                                      builder: (context) {
                                        final users =
                                            model.data?[itemCount].users ?? [];
                                        final userCount = users.length;

                                        if (userCount > 1) {
                                          // إذا كان هناك أكثر من يوزر، أعرض الصور في Stack
                                          return Stack(
                                            children: List.generate(
                                              userCount > 3
                                                  ? 3
                                                  : userCount, // حد أقصى 3 صور
                                              (userIndex) => PositionedItem(
                                                image:
                                                    users[userIndex].userImage,
                                                padding:
                                                    15.w * userIndex.toDouble(),
                                              ),
                                            ),
                                          );
                                        } else if (userCount == 1) {
                                          // إذا كان يوزر واحد فقط، أعرض الاسم
                                          return Center(
                                            child: Text(
                                              users.first.userName ?? 'null',
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black87,
                                              ),
                                              textAlign: TextAlign.center,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          );
                                        } else {
                                          // إذا لم يكن هناك يوزرز
                                          return const SizedBox();
                                        }
                                      },
                                    ),
                                  ),
                                  3.pw,
                                  Text(
                                    "${model.data?[itemCount].users?.length ?? 0}",
                                    style: MainTextStyle.boldTextStyle(
                                      fontSize: 16,
                                      color: MainColors.secondaryDark,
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
      ),
    );
  }
}
