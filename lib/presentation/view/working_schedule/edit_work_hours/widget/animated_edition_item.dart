import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/adding_icon_container.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/change_daily_work_hours_bottom_sheet.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedEditionItem extends StatefulWidget {
  final bool? freeDay;
  final String? day;
  final int dayIndex;
  const AnimatedEditionItem({
    super.key = const Key("0"),
    this.freeDay = false,
    this.day,
    required this.dayIndex,
  });

  @override
  State<AnimatedEditionItem> createState() => _AnimatedEditionItemState();
}

class _AnimatedEditionItemState extends State<AnimatedEditionItem> {
  @override
  Widget build(BuildContext context) {
    var cubit = WorkingScheduleCubit.get(context);
    return Container(
      // duration: const Duration(microseconds: 600),
      width: widget.freeDay! ? 260.w : 343.w,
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
                    padding: EdgeInsets.only(top: widget.freeDay! ? 0 : 10.h),
                    child: SizedBox(
                      width: 50.w,
                      child: Text(
                        widget.day ?? "",
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 15,
                          color: MainColors.blackText,
                        ),
                      ),
                    ),
                  ),
                  15.pw,
                  !widget.freeDay!
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: List.generate(
                            cubit.dayAppointmentList[widget.dayIndex].length,
                            (index) => cubit.dayAppointmentList[widget.dayIndex]
                                .map(
                                  (e) => ScheduleRow(
                                    isditable: true,
                                    startTime: e.startTime,
                                    endTime: e.endTime,
                                    onEndTimeTap: () {
                                      showModalSheet(
                                        isFixedSize: true,
                                        
                                        context,
                                        widget:
                                            ChangeDailyWorkingScheduleBottomSheet(
                                          cubit: cubit,
                                        ),
                                      ).then(
                                        (value) {
                                          cubit.editEndTime(
                                            // ignore: use_build_context_synchronously
                                            context,
                                            widget.dayIndex,
                                            index,
                                          );
                                        },
                                      );
                                    },
                                    onStartTap: () {
                                      showModalSheet(
                                        context,
                                        widget:
                                            ChangeDailyWorkingScheduleBottomSheet(
                                          cubit: cubit,
                                        ),
                                      ).then(
                                        (value) {
                                          cubit.editStartTime(
                                            // ignore: use_build_context_synchronously
                                            context,
                                            widget.dayIndex,
                                            index,
                                          );
                                        },
                                      );
                                    },
                                    dayIndex: widget.dayIndex,
                                  ),
                                )
                                .toList()[index],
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
              10.pw,
              //! close icon
              !widget.freeDay!
                  ? Padding(
                      padding: EdgeInsets.only(top: 11.h),
                      child: InkWell(
                        onTap: () {
                          if (cubit
                              .dayAppointmentList[widget.dayIndex].isNotEmpty) {
                            cubit.removeLastItem(widget.dayIndex);
                          } else {
                            cubit.changeFreeDayState();
                          }
                        },
                        child: Icon(
                          Icons.close,
                          size: 18.r,
                        ),
                      ),
                    )
                  : 0.ph,

              15.pw,
              //! adding icon
              Padding(
                padding: EdgeInsets.only(top: widget.freeDay! ? 0 : 10.h),
                child: AddingIconContainer(
                  onTap: () {
                    cubit.fillDayList(
                      widget.dayIndex,
                      context,
                      isEditable: true,
                    );
                  },
                ),
              ),
              15.pw,
              //! copy icon
              !widget.freeDay!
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

void timeWork() {
  workingHoursList = [];
  if (workingHoursList.isEmpty) {
    for (int i = 0; i <= 9; i++) {
      workingHoursList.add(" 0$i : 00");
    }
  }
}

List<String> workingHoursList = []; //! from zero to nine
