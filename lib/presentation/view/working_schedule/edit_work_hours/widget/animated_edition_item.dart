import 'dart:developer';

import 'package:eazifly/core/enums/week_days_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/adding_icon_container.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/functions.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/overlap.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedEditionItem extends StatelessWidget {
  final bool? freeDay;
  final String? day;
  final int dayIndex;
  final int index;
  const AnimatedEditionItem({
    super.key = const Key("0"),
    this.freeDay = false,
    this.day,
    required this.dayIndex,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = WorkingScheduleCubit.get(context);
    return Container(
      width: freeDay! ? 260.w : 343.w,
      // color: MainColors.red,
      constraints: BoxConstraints(
        minHeight: 42.h,
      ),
      child: BlocBuilder<WorkingScheduleCubit, WorkingScheduleState>(
        builder: (context, state) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: freeDay! ? 0 : 10.h),
                    child: SizedBox(
                      width: 50.w,
                      child: Text(
                        day ?? "",
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 15,
                          color: MainColors.blackText,
                        ),
                      ),
                    ),
                  ),
                  15.pw,
                  !freeDay!
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: List.generate(
                            cubit.dayAppointmentList[dayIndex].length,
                            (index) {
                              final currentAppointment =
                                  cubit.dayAppointmentList[dayIndex][index];
                              return cubit.dayAppointmentList[dayIndex].map(
                                (e) {
                                  log(WeekDaysEnum
                                      .values[dayIndex].requestValue);
                                  // log("current appointment ${currentAppointment.startTime} ${currentAppointment.endTime}"
                                  // cubit.fillAvailability(
                                  //     day: WeekDaysEnum
                                  //         .values[dayIndex].requestValue,
                                  //     dayIndex: dayIndex,
                                  //     startTime: e.startTime ?? "",
                                  //     endTime: e.endTime ?? "");
                                  return ScheduleRow(
                                    overlapValidation:
                                        TimeSlotValidator.hasOverlap(
                                      currentIndex: index,
                                      existingAppointments:
                                          cubit.dayAppointmentList[dayIndex],
                                      newStartTime: e.startTime ?? "",
                                      newEndTime: e.endTime ?? "",
                                    ),
                                    isValid: timeDiffValidation(
                                        startTime:
                                            currentAppointment.startTime ?? "",
                                        endTime:
                                            currentAppointment.endTime ?? ""),
                                    index: index,
                                    isditable: true,
                                    startTime:
                                        "${currentAppointment.startTime}",
                                    endTime: currentAppointment.endTime,
                                    onEndTimeTap: () {
                                      onEndSlotTapped(
                                        context: context,
                                        cubit: cubit,
                                        dayIndex: dayIndex,
                                        index: index,
                                      );
                                    },
                                    onStartTap: () {
                                      onStartSlotTapped(
                                        context: context,
                                        cubit: cubit,
                                        index: index,
                                        dayIndex: dayIndex,
                                      );
                                    },
                                    dayIndex: dayIndex,
                                  );
                                },
                              ).toList()[index];
                            },
                          ),
                        )
                      : Text(
                          "لا يوجد مواعيد",
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 14,
                            color: MainColors.blueTextColor,
                          ),
                        ),
                ],
              ),

              15.pw,
              //! adding icon
              Padding(
                padding: EdgeInsets.only(top: freeDay! ? 0 : 10.h),
                child: AddingIconContainer(
                  onTap: () {
                    cubit.fillDayList(
                      dayIndex,
                      index,
                      context,
                      isEditable: true,
                    );
                    cubit.fillAvailability(
                      day: WeekDaysEnum.values[dayIndex].requestValue,
                      dayIndex: dayIndex,
                      slotIndex: index,
                      // startTime: startTime,
                      // endTime: endTime,
                    );
                  },
                ),
              ),
              15.pw,
              //! copy icon
              !freeDay!
                  ? Padding(
                      padding: EdgeInsets.only(top: 10.h),
                      child: InkWell(
                        onTap: () {},
                        child: SvgPicture.asset(
                          MyImages.copyDocument,
                        ),
                      ),
                    )
                  : 0.pw,
            ],
          );
        },
      ),
    );
  }
}

bool timeDiffValidation({
  required String startTime,
  required String endTime,
}) {
  String timeString = startTime;
  List<String> parts = timeString.split(':');
  String e = endTime;
  List<String> eParts = e.split(':');
  DateTime start = DateTime(DateTime.now().year, DateTime.now().month,
      DateTime.now().day, int.parse(parts[0]), int.parse(parts[1]));
  DateTime end = DateTime(DateTime.now().year, DateTime.now().month,
      DateTime.now().day, int.parse(eParts[0]), int.parse(eParts[1]));

  return end.isAfter(start);
}
