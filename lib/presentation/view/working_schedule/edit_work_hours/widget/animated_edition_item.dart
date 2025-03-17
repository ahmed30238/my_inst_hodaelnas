import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/adding_icon_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedEditionItem extends StatelessWidget {
  final bool? freeDay;
  final String? day;
  const AnimatedEditionItem({
    super.key,
    this.freeDay = false,
    this.day,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = WorkingScheduleCubit.get(context);
    return AnimatedContainer(
      duration: const Duration(microseconds: 600),
      width: freeDay! ? 260.w : 343.w,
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
                  SizedBox(
                    width: 50.w,
                    child: Text(
                      day ?? "",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 15,
                        color: MainColors.blackText,
                      ),
                    ),
                  ),
                  15.pw,
                  // freeDay!
                  //     ? Text(
                  //         "لا يوجد مواعيد",
                  //         style: MainTextStyle.boldTextStyle(
                  //           fontSize: 14,
                  //           color: MainColors.blueTextColor,
                  //         ),
                  //       )
                  //     :

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: List.generate(
                          cubit.scheduleRowList.length,
                          (index) => cubit.scheduleRowList[index],
                        ).itemPadding(
                          bottomPadding: 8.h,
                        ),
                      ),
                      10.pw,
                    
                    ],
                  ),
                ],
              ),

              // !freeDay!
              //     ?

              // : 0.pw,
              15.pw,
              //! adding icon
              AddingIconContainer(
                onTap: () {
                  cubit.addToScheduleList(context);
                },
              ),
              15.pw,
              !freeDay!
                  ? InkWell(
                      onTap: () {},
                      child: SvgPicture.asset(
                        MyImages.copyDocument,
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

void t() {
  for (int i = 0; i <= 9; i++) {
    workingHoursList.add(" 0$i : 00");
  }
}

List<String> workingHoursList = [];
