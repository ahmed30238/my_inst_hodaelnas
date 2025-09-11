import 'dart:developer';

import 'package:badges/badges.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/cancel_session_bottom_sheet_widget.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_data_item.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_link_item.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_stats_row.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_stats_row_shimmer.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_timetable_loader_container.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/assignments_shimmer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body_shimmer.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureView extends StatefulWidget {
  final int sessionId;

  const LectureView({super.key, required this.sessionId});

  @override
  State<LectureView> createState() => _LectureViewState();
}

class _LectureViewState extends State<LectureView>
    with TickerProviderStateMixin {
  late LectureCubit cubit;

  // late StudentsCubit studentsCubit;

  @override
  void initState() {
    cubit = LectureCubit.get(context);
    // studentsCubit = StudentsCubit.get(context);

    cubit.initController(
      vsync: this,
      sessionId: widget.sessionId,
      context: context,
      programId:
          int.tryParse(
            cubit.getSessionDetailsEntities?.data?.programId ?? "0",
          ) ??
          0,
    );

    cubit.getCancelSessionReason();

    super.initState();
    cubit.getSessionDetails(sessionId: widget.sessionId).then((value) {
      cubit.fillUserId(cubit.usersList[cubit.userIndex].id ?? -1);
      log("user id is ${cubit.usersList[cubit.userIndex].id ?? -1}");
    });
  }

  Widget _buildTabContentWithState(int tabIndex) {
    // التحقق من حالة التحميل لكل تاب
    switch (tabIndex) {
      case 0: // تاب الإحصائيات
        return cubit.tabsView(context)[tabIndex];

      case 1: // تاب المواعيد هتيجي من البرامج
        if (cubit.getSessionsUsingProgramIdLoader) {
          return const LectureTimeTableShimmer();
        }
        return cubit.tabsView(context)[tabIndex];
      // return cubit.tabsView(context)[tabIndex];

      case 2: // تاب الامتحانات من البرامج
        if (cubit.getProgramQuizzesUsingProgramIdLoader) {
          return const ExamBodyShimmerList();
        }
        return cubit.tabsView(context)[tabIndex];

      case 3: // تاب التسليمات موجودة
        if (cubit.getSessionAssignmentsLoader) {
          return const AssignmentsShimmerList();
        }
        return cubit.tabsView(context)[tabIndex];

      case 4: // تاب التقارير موجوة
        if (cubit.getSessionReportsLoader) {
          return const ExamBodyShimmerList();
        }
        return cubit.tabsView(context)[tabIndex];

      case 5: // تاب الملاحظات من الطلاب
        if (cubit.getFeedbackLoader) {
          return const ExamBodyShimmerList();
        }
        return cubit.tabsView(context)[tabIndex];

      default:
        return cubit.tabsView(context)[tabIndex];
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight.h),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) => cubit.getSessionDetailsLoading
              ? const LinearProgressIndicator()
              : CustomAppBar(
                  mainTitle:
                      cubit.getSessionDetailsEntities?.data?.programTitle ?? "",
                  leadingText: lang.schedule,
                  isCenterTitle: true,
                  leadingCustomWidth: 85.w,
                  onLeadinTap: () => Navigator.pop(context),
                ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          10.ph,
          BlocBuilder<LectureCubit, LectureState>(
            builder: (context, state) {
              if (cubit.getSessionDetailsLoading) {
                return const LectureStatsShimmer();
              }
              var model = cubit.getSessionDetailsEntities?.data;
              return LectureStats(
                horizontalPadding: 0,
                stdName: model?.users?.first.userName ?? "",
                sessionDuration: "${model?.duration} ${lang.minutes}",
                studentImage:
                    model?.users?.map((e) => e.userImage ?? "").toList() ??
                    [""],
                subscribedStudents: model?.users?.length.toString() ?? "0",
                state: model?.status?.key ?? "",
                statusLabel: model?.status?.label ?? "",
              );
            },
            bloc: cubit,
          ),
          // if () ...{
          24.ph,
          BlocBuilder<LectureCubit, LectureState>(
            bloc: cubit,
            builder: (context, state) {
              if (cubit.getSessionDetailsLoading) {
                return const Center(
                  child:
                      CircularProgressIndicator(), // يمكنك استبداله بأي لودر تفضله
                );
              }
              if (cubit.getSessionDetailsEntities?.data?.status?.key ==
                      "pending" ||
                  cubit.getSessionDetailsEntities?.data?.status?.key ==
                      "started") {
                var model = cubit.getSessionDetailsEntities?.data;
                if (model != null) {}
                int duration =
                    int.tryParse(model?.duration ?? "0") ??
                    0; // مدة المحاضرة بالدقائق
                var timeDifference = model?.sessionDatetime?.difference(
                  DateTime.now(),
                );

                String timeMessage = lang.sessionFinished;

                if (timeDifference != null) {
                  if (timeDifference.isNegative) {
                    final minutesPassed = timeDifference.inMinutes.abs();

                    if (minutesPassed > duration) {
                      timeMessage = lang.sessionFinished;
                      log("${widget.sessionId}");
                      context.read<HomePageCubit>().changeSessionStatus(
                        sessionId: widget.sessionId,
                        status: "ended",
                      );
                    } else {
                      context.read<HomePageCubit>().changeSessionStatus(
                        sessionId: widget.sessionId,
                        status: "started",
                      );
                      timeMessage = lang.sessionInProgress;
                    }
                  } else {
                    final totalMinutes = timeDifference.inMinutes;
                    final totalHours = timeDifference.inHours;
                    final days = totalHours ~/ 24;
                    final remainingHours = totalHours % 24;
                    final minutes = totalMinutes % 60;

                    if (days > 0) {
                      timeMessage =
                          "${lang.after} $days ${lang.day}${days == 2
                              ? context.isArabicLanguage
                                    ? "ين"
                                    : ""
                              : ""}";
                      if (remainingHours > 0) {
                        timeMessage += " و$remainingHours ${lang.hour}";
                      }
                    } else if (totalHours > 0) {
                      timeMessage =
                          "${lang.after} $totalHours ${lang.hour}${minutes > 0 ? " ${lang.and}$minutes ${lang.minute}" : ""}";
                    } else if (minutes > 0) {
                      timeMessage = "${lang.after} $minutes ${lang.minute}";
                    } else {
                      timeMessage = lang.now;
                    }
                  }
                }

                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    LectureData(remainingTimeToLecture: timeMessage),
                    16.pw,
                    LectureLink(model: model!),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
          // },
          16.ph,
          BlocBuilder<LectureCubit, LectureState>(
            bloc: cubit,
            builder: (context, state) {
              if (cubit.getSessionDetailsLoading) {
                return const BtnShimmer();
              }
              var model = cubit.getSessionDetailsEntities?.data;
              bool isVisible =
                  model?.status?.key != "finished" &&
                  model?.status?.key != "canceled";

              return isVisible
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child:
                          model?.status?.key == "pending" ||
                              model?.status?.key == "started"
                          ? Row(
                              children: [
                                CustomElevatedButton(
                                  text: lang.cancelLecture,
                                  borderColor: MainColors.primary,
                                  onPressed: () async {
                                    showModalSheet(
                                      isFixedSize: true,
                                      minHeight: 405.h,
                                      context,
                                      widget: BlocProvider.value(
                                        value: cubit,
                                        child: CancelSessionBottomSheetWidget(
                                          cubit: cubit,
                                          sessionId: widget.sessionId,
                                        ),
                                      ),
                                    );
                                  },
                                  textStyle: MainTextStyle.mediumTextStyle(
                                    fontSize: 14,
                                    color: MainColors.primary,
                                  ),
                                  height: 42.h,
                                  width: 123.w,
                                  color: MainColors.background,
                                  radius: 16.r,
                                ),
                                12.pw,
                                CustomElevatedButton(
                                  width: 208.w,
                                  text: lang.goToLecture,
                                  onPressed: () {
                                    handleJoinSession(
                                      context: context,
                                      cubit: context.read<HomePageCubit>(),
                                      sessionId: model?.id ?? 0,
                                      meetingUrl: model?.meetingUrl ?? '',
                                      sessionStartTime: model?.sessionDatetime,
                                      duration:
                                          int.tryParse(model?.duration ?? "") ??
                                          0,
                                      lectureState: model?.status?.key ?? "",
                                    );
                                  },
                                  height: 42.h,
                                  color: MainColors.primary,
                                  radius: 16.r,
                                ),
                              ],
                            )
                          : model?.status?.key == "ended"
                          ? CustomElevatedButton(
                              text: lang.writeReport,
                              onPressed: () => Navigator.pushNamed(
                                context,
                                RoutePaths.lectureReportView,
                                arguments: {
                                  "programId": int.tryParse(
                                    model?.programId ?? "0",
                                  ),
                                  "sessionId": model?.id ?? 0,
                                  "userId": cubit.userId,
                                },
                              ),
                              height: 42.h,
                              color: MainColors.primary,
                              radius: 16.r,
                            )
                          : const SizedBox.shrink(),
                    )
                  : const SizedBox.shrink();
            },
          ),
          20.ph,
          BlocBuilder<LectureCubit, LectureState>(
            bloc: cubit,
            builder: (context, state) {
              var model = cubit.getSessionDetailsEntities?.data;
              if (cubit.getSessionDetailsLoading) {
                return const LinearProgressIndicator();
              }
              return StudentsChangeItem(
                onNextTap: cubit.onNextUserTapped,
                onPreviousTap: cubit.onPreviousUserTapped,
                studentName: model?.users?[cubit.userIndex].userName ?? "",
                allStudentLength: model?.users?.length ?? 0,
                currentStudent: model?.users?.length ?? 0,
              );
            },
          ),
          1.ph,
          BlocBuilder<LectureCubit, LectureState>(
            builder: (context, state) {
              return CustomTabBar(
                controller: cubit.controller,
                tabs: List.generate(cubit.tabs.length, (index) {
                  bool isSelected = cubit.controller.index == index;
                  bool allNotesRead = StudentsCubit.get(
                    context,
                  ).isReadNote.every((element) => element);

                  bool isLoading = false;
                  switch (index) {
                    case 1:
                      isLoading = cubit.getSessionsUsingProgramIdLoader;
                      break;
                    case 2:
                      isLoading = cubit.getProgramQuizzesUsingProgramIdLoader;
                      break;
                    case 3:
                      isLoading = cubit.getSessionAssignmentsLoader;
                      break;
                    case 4:
                      isLoading = cubit.getSessionReportsLoader;
                      break;
                    case 5:
                      isLoading = cubit.getFeedbackLoader;
                      break;
                  }

                  Widget tabWidget = Text(
                    cubit.tabs[index],
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: isSelected
                          ? MainColors.primary
                          : MainColors.onSurfaceSecondary,
                    ),
                  );

                  // إضافة مؤشر التحميل للتاب النشط
                  if (isLoading && isSelected) {
                    tabWidget = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 12.w,
                          height: 12.h,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: MainColors.primary,
                          ),
                        ),
                        8.pw,
                        tabWidget,
                      ],
                    );
                  }

                  return index == 5
                      ? Badge(
                          showBadge: !allNotesRead,
                          position: BadgePosition.topEnd(top: -10.h, end: -2.w),
                          child: tabWidget,
                        )
                      : tabWidget;
                }),
              );
            },
          ),
          8.ph,
          // محتوى التابات مع BlocBuilder للتحديث التلقائي
          BlocBuilder(
            bloc: cubit,
            builder: (context, states) {
              return _buildTabContentWithState(cubit.controller.index);
            },
          ),
          8.ph,
        ],
      ),
    );
  }
}

class BtnShimmer extends StatelessWidget {
  const BtnShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: 48.h, width: 343.w, child: const ShimmerWidget());
  }
}
