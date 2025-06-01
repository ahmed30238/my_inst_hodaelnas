import 'dart:convert';

import 'package:badges/badges.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/cancel_session_bottom_sheet_widget.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_data_item.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_link_item.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_stats_row.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_stats_row_shimmer.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/assignments_shimmer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body_shimmer.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';

class LectureView extends StatefulWidget {
  final int sessionId;
  const LectureView({
    super.key,
    required this.sessionId,
  });

  @override
  State<LectureView> createState() => _LectureViewState();
}

class _LectureViewState extends State<LectureView>
    with TickerProviderStateMixin {
  late LectureCubit cubit;
  late StudentsCubit studentsCubit;
  late LoginDataModel loginData;

  @override
  void initState() {
    cubit = LectureCubit.get(context);
    studentsCubit = StudentsCubit.get(context);

    loginData = LoginDataModel.fromJson(
      jsonDecode(
        GetStorage().read(StorageEnum.loginModel.name),
      ),
    );
    cubit.getSessionDetails(sessionId: widget.sessionId);

    cubit.initController(
        vsync: this,
        sessionId: widget.sessionId,
        context: context,
        programId: int.tryParse(
                cubit.getSessionDetailsEntities?.data?.programId ?? "0") ??
            0);
    cubit.getCancelSessionReason();

    super.initState();
  }

  Widget _buildTabContentWithState(int tabIndex) {
    // التحقق من حالة التحميل لكل تاب
    switch (tabIndex) {
      case 0: // تاب الإحصائيات
        return cubit.tabsView(context)[tabIndex];

      case 1: // تاب المواعيد هتيجي من البرامج
        return cubit.tabsView(context)[tabIndex];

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
          return const CircularProgressIndicator();
        }
        return cubit.tabsView(context)[tabIndex];

      case 5: // تاب الملاحظات من الطلاب
        if (studentsCubit.getFeedbackLoader) {
          return const CircularProgressIndicator.adaptive();
        }
        return cubit.tabsView(context)[tabIndex];

      default:
        return cubit.tabsView(context)[tabIndex];
    }
  }

  // Widget _buildTabLoader(String message) {
  //   return Padding(
  //     padding: EdgeInsets.all(20.w),
  //     child: Column(
  //       children: [
  //         40.ph,
  //         const CircularProgressIndicator(
  //           color: MainColors.blueTextColor,
  //         ),
  //         16.ph,
  //         Text(
  //           message,
  //           style: MainTextStyle.mediumTextStyle(
  //             fontSize: 14,
  //             color: MainColors.grayTextColors,
  //           ),
  //         ),
  //         20.ph,
  //         // شيمر لمحاكاة المحتوى
  //         ...List.generate(
  //           3,
  //           (index) => Padding(
  //             padding: EdgeInsets.only(bottom: 12.h),
  //             child: SizedBox(
  //               height: 60.h,
  //               width: double.infinity,
  //               child: const ShimmerWidget(),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "محاضرة رياضيات للصف السادس",
        leadingText: "المواعيد",
        isCenterTitle: true,
        leadingCustomWidth: 80.w,
        onLeadinTap: () => Navigator.pop(context),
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
                sessionDuration: "${model?.duration} دقيقة",
                subscribedStudents: model?.users?.length.toString() ?? "0",
                state: model?.status ?? "",
              );
            },
            bloc: cubit,
          ),
          if (cubit.getSessionDetailsEntities?.data?.status == "pending" ||
              cubit.getSessionDetailsEntities?.data?.status == "started") ...{
            24.ph,
            BlocBuilder<LectureCubit, LectureState>(
              bloc: cubit,
              builder: (context, state) {
                var model = cubit.getSessionDetailsEntities?.data;
                var diffInMinutes = model?.sessionDatetime
                    ?.difference(DateTime.now())
                    .inMinutes
                    .toString();
                var diffInHours = model?.sessionDatetime
                    ?.difference(DateTime.now())
                    .inHours
                    .toString();
                String diff = "";
                String show = "";
                if (int.parse(diffInHours ?? "1") < 1) {
                  diff = diffInMinutes ?? "";
                  show = "بعد $diff دقيقة";
                } else {
                  diff = diffInHours ?? "";
                  show = "بعد $diff ساعة";
                }
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    LectureData(
                      remainingTimeToLecture: show,
                    ),
                    16.pw,
                    LectureLink(
                      state: model?.status ?? "",
                      url: "https://www.facebook.com/",
                    ),
                  ],
                );
              },
            ),
          },
          16.ph,
          BlocBuilder<LectureCubit, LectureState>(
            bloc: cubit,
            builder: (context, state) {
              if (cubit.getSessionDetailsLoading) {
                return const BtnShimmer();
              }
              var model = cubit.getSessionDetailsEntities?.data;
              bool isVisible =
                  model?.status != "finished" && model?.status != "canceled";

              return isVisible
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: model?.status == "pending" ||
                              model?.status == "started"
                          ? Row(
                              children: [
                                CustomElevatedButton(
                                  text: "الغاء المحاضرة",
                                  borderColor: MainColors.blueTextColor,
                                  onPressed: () async {
                                    showModalSheet(
                                      isFixedSize: true,
                                      minHeight: 405.h,
                                      context,
                                      widget: BlocProvider.value(
                                        value: cubit,
                                        child: CancelSessionBottomSheetWidget(
                                            cubit: cubit),
                                      ),
                                    );
                                  },
                                  textStyle: MainTextStyle.mediumTextStyle(
                                    fontSize: 14,
                                    color: MainColors.blueTextColor,
                                  ),
                                  height: 42.h,
                                  width: 123.w,
                                  color: MainColors.white,
                                  radius: 16.r,
                                ),
                                12.pw,
                                CustomElevatedButton(
                                  width: 208.w,
                                  text: "التوجهة الي المحاضرة",
                                  onPressed: () => Navigator.pushNamed(
                                    context,
                                    RoutePaths.lectureDetailsView,
                                  ),
                                  height: 42.h,
                                  color: MainColors.blueTextColor,
                                  radius: 16.r,
                                ),
                              ],
                            )
                          : model?.status == "ended"
                              ? CustomElevatedButton(
                                  text: "كتابة التقرير",
                                  onPressed: () => Navigator.pushNamed(
                                      context, RoutePaths.lectureReportView,
                                      arguments: {
                                        "programId": int.tryParse(
                                            model?.programId ?? "0"),
                                        "sessionId": model?.id ?? 0,
                                        "userId": model?.users?[0].id ?? 0,
                                      }),
                                  height: 42.h,
                                  color: MainColors.blueTextColor,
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
              return StudentsChangeItem(
                studentName: model?.users?[0].userName ?? "",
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
                tabs: List.generate(
                  cubit.tabs.length,
                  (index) {
                    bool isSelected = cubit.controller.index == index;
                    bool allNotesRead = StudentsCubit.get(context)
                        .isReadNote
                        .every((element) => element);

                    // التحقق من حالة التحميل للتاب الحالي
                    bool isLoading = false;
                    switch (index) {
                      case 2:
                        isLoading = false;
                        // isLoading = studentsCubit.getUserQuizzesLoader;
                        break;
                      case 3:
                        isLoading = cubit.getSessionAssignmentsLoader;
                        break;
                      case 4:
                        isLoading = cubit.getSessionReportsLoader;
                        break;
                      case 5:
                        isLoading = false;
                        // isLoading = studentsCubit.getUserFeedBackLoader;
                        break;
                    }

                    Widget tabWidget = Text(
                      cubit.tabs[index],
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 12,
                        color: isSelected
                            ? MainColors.blueTextColor
                            : MainColors.grayTextColors,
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
                              color: MainColors.blueTextColor,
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
                            position: BadgePosition.topEnd(
                              top: -10.h,
                              end: -2.w,
                            ),
                            child: tabWidget,
                          )
                        : tabWidget;
                  },
                ),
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
  const BtnShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.h,
      width: 343.w,
      child: const ShimmerWidget(),
    );
  }
}
