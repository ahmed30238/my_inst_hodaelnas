import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/adding_icon_container.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedEditionItem extends StatelessWidget {
  final bool? freeDay;
  const AnimatedEditionItem({
    super.key,
    this.freeDay = false,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = WorkingScheduleCubit.get(context);
    return AnimatedContainer(
      duration: const Duration(microseconds: 600),
      // height: 42.h,
      width: freeDay! ? 260.w : 343.w,
      // color: Colors.brown,
      constraints: BoxConstraints(
        minHeight: 42.h,
      ),
      child: BlocBuilder<WorkingScheduleCubit, WorkingScheduleState>(
        builder: (context, state) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "السبت",
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 15,
                          color: MainColors.blackText,
                        ),
                      ),
                      15.pw,
                      freeDay!
                          ? Text(
                              "لا يوجد مواعيد",
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 14,
                                color: MainColors.blueTextColor,
                              ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: List.generate(
                                WorkingScheduleCubit.get(context)
                                    .scheduleRowList
                                    .length,
                                (index) => WorkingScheduleCubit.get(context)
                                    .scheduleRowList[index],
                              ).itemPadding(
                                bottomPadding: 8.h,
                              ),
                            ),
                    ],
                  ),
                ],
              ),
              10.pw,
              !freeDay!
                  ? InkWell(
                      onTap: () {
                        if (WorkingScheduleCubit.get(context)
                            .scheduleRowList
                            .isNotEmpty) {
                          cubit.scheduleRowList.removeLast();
                        } else {
                          WorkingScheduleCubit.get(context)
                              .changeFreeDayState();
                        }
                      },
                      child: SvgPicture.asset(
                        MyImages.community,
                      ),
                    )
                  : 0.pw,
              15.pw,
              AddingIconContainer(
                onTap: () {
                  WorkingScheduleCubit.get(context)
                      .scheduleRowList
                      .add(const ScheduleRow());
                  print(WorkingScheduleCubit.get(context).scheduleRowList);
                },
              ),
              15.pw,
              !freeDay! ? SvgPicture.asset(MyImages.copyDocument) : 0.pw,
            ],
          );
        },
      ),
    );
  }
}
