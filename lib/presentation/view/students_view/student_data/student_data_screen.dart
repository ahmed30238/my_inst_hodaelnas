import 'dart:developer';

import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/stats_area.dart';
import 'package:eazifly/core/component/under_list_container_btn.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/student_appointment_view.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_timetable_loader_container.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/assignments_shimmer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/deliveries_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body_shimmer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/note_shimmer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/notes_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/report_body.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/row_text.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/row_text_loader.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../controller/test_delivery/tests_and_delivery_cubit.dart';

class StudentDataScreen extends StatefulWidget {
  final int userId;
  final int programId;

  const StudentDataScreen({
    super.key,
    required this.userId,
    required this.programId,
  });

  @override
  State<StudentDataScreen> createState() => _StudentDataScreenState();
}

class _StudentDataScreenState extends State<StudentDataScreen>
    with SingleTickerProviderStateMixin {
  late StudentsCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = StudentsCubit.get(context);
    context.read<ChatsCubit>().getOldChats();
    cubit.initController(
      vsync: this,
      programId: widget.programId,
      userId: widget.userId,
    );

    cubit.getUserProfile(userId: widget.userId, programId: widget.programId);
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight.h),
        child: BlocBuilder<StudentsCubit, StudentsState>(
          builder: (context, state) {
            var user = cubit.userProfileEntities?.data?.user;
            return CustomAppBar(
              mainTitle: user != null
                  ? "${user.firstName} ${user.lastName}"
                  : "",
              leadingText: lang.students,
              isCenterTitle: true,
              customAction: [
                InkWell(
                  onTap: () {},
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: SvgPicture.asset(MyImages.verticalDots),
                  ),
                ),
              ],
              onLeadinTap: () => Navigator.pop(context),
            );
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                24.ph,
                BlocBuilder<StudentsCubit, StudentsState>(
                  builder: (context, state) {
                    var user = cubit.userProfileEntities?.data?.user;
                    return cubit.getUserProfileLoader
                        ? const CircularProgressIndicator.adaptive().center()
                        : AvatarImage(
                            width: 100.w,
                            height: 100.h,
                            imageUrl: user?.image ?? "",
                            shape: BoxShape.circle,
                            fit: BoxFit.contain,
                          );
                  },
                ),
                const RowTexts(staticData: true),
                BlocBuilder<StudentsCubit, StudentsState>(
                  builder: (context, state) {
                    if (state is GetUserProfileLoadingState) {
                      return const RowTextLoader();
                    } else if (cubit.userProfileEntities != null) {
                      return RowTexts(
                        userProfileModel: cubit.userProfileEntities!.data!,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 13,
                          color: MainColors.onSecondary,
                        ),
                        attendancePercent: true,
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
                20.ph,
                // BlocBuilder<StudentsCubit, StudentsState>(
                //   builder: (context, state) {
                //     if (cubit.userProfileEntities != null) {
                //       return InkWell(
                //         onTap: cubit.changeNextLect,
                //         child: LectureDetailsContainer(
                //           model: cubit.userProfileEntities!,
                //           index: 0,
                //           isNextLect: cubit.isNextLect,
                //         ),
                //       );
                //     } else {
                //       return const CircularProgressIndicator.adaptive();
                //     }
                //   },
                // ),
                16.ph,
                BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) => _StudentTabs(),
                ),
                8.ph,
                BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) => _StudentTabViews(widget.userId),
                ),
              ],
            ),
          ),
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              if (cubit.studentsEntities == null) {
                return const CircularProgressIndicator.adaptive();
              }
              var chatId = cubit.studentsEntities?.data
                  ?.firstWhere(
                    (element) => element.student?.id == widget.userId,
                  )
                  .student
                  ?.chatId;
              log("chat id is $chatId");

              return UnderListContainer(userId: widget.userId, chatId: chatId);
            },
          ),
        ],
      ),
    );
  }
}

class _StudentTabViews extends StatelessWidget {
  final int userId;

  const _StudentTabViews(this.userId);

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    final cubit = StudentsCubit.get(context);

    final currentIndex = cubit.controller?.index ?? 0;

    switch (currentIndex) {
      case 0:
        return StatsArea(chartData: chartData, gradientColors: gradientColors);

      case 1:
        return cubit.getSessionsLoader
            ? const LectureTimeTableShimmer()
            : TimeTable(
                model: cubit.getUserSessionsEntities!,
                separatorPadding: 8.h,
              );
      case 2:
        return cubit.getQuizzesLoader
            ? const ExamBodyShimmerList()
            : GestureDetector(
                child: ExamBodyWidget(
                  onTap: (index) {
                    Navigator.pushNamed(
                      context,
                      RoutePaths.examViewPath,
                      arguments: {
                        "quizId": cubit.getUserQuizzesEntities?.data?[index].id,
                      },
                    );
                  },
                  listLength: cubit.getUserQuizzesEntities?.data?.length ?? 0,
                  state:
                      (cubit.getUserQuizzesEntities?.data
                          ?.map((e) => e.level ?? "")
                          .toList() ??
                      []),
                  subTitle:
                      (cubit.getUserQuizzesEntities?.data
                          ?.map((e) => e.level ?? "")
                          .toList() ??
                      []),
                  title:
                      (cubit.getUserQuizzesEntities?.data
                          ?.map((e) => e.title ?? "")
                          .toList() ??
                      []),

                  // model: cubit.getUserQuizzesEntities!
                ),
              );
      case 3:
        return cubit.getAssignmentLoader
            ? const AssignmentsShimmerList()
            : DeliveriesBodyWidget(
                studentMark:
                    cubit.getStudentAssignmentEntities?.data
                        ?.map(
                          (e) =>
                              e.studenAssignment
                                  ?.firstWhere(
                                    (element) =>
                                        int.tryParse(element.userId ?? "0") ==
                                        userId,
                                  )
                                  .mark
                                  ?.toString() ??
                              "",
                        )
                        .toList() ??
                    [],
                state:
                    cubit.getStudentAssignmentEntities?.data
                        ?.map(
                          (e) =>
                              e.studenAssignment
                                  ?.firstWhere(
                                    (element) =>
                                        int.tryParse(element.userId ?? "0") ==
                                        userId,
                                  )
                                  .status
                                  ?.toString() ??
                              "",
                        )
                        .toList() ??
                    [],
                fullMark:
                    cubit.getStudentAssignmentEntities?.data
                        ?.map(
                          (e) =>
                              e.studenAssignment
                                  ?.firstWhere(
                                    (element) =>
                                        int.tryParse(element.userId ?? "0") ==
                                        userId,
                                  )
                                  .mark // TODO => Need full assignment Mark
                                  ?.toString() ??
                              "0",
                        )
                        .toList() ??
                    [],
                onTap: (index) {
                  Navigator.pushNamed(
                    context,
                    RoutePaths.homeworkEvaluationPath,
                    arguments: {
                      "cubit": context.read<TestsAndDeliveryCubit>(),
                      "assignmentId":
                          cubit.getStudentAssignmentEntities?.data?[index].id,
                    },
                  );
                },
                listLength:
                    cubit.getStudentAssignmentEntities?.data?.length ?? 0,
                title:
                    cubit.getStudentAssignmentEntities?.data
                        ?.map((e) => e.title?.toString() ?? "")
                        .toList() ??
                    [],
                subTitle:
                    cubit.getStudentAssignmentEntities?.data
                        ?.map((e) => e.text?.toString() ?? "")
                        .toList() ??
                    [],
                hasNote:
                    cubit.getStudentAssignmentEntities?.data
                        ?.map((e) => false)
                        .toList() ??
                    [],
              );
      case 4:
        var title =
            cubit.getUserReportsEntity?.data
                ?.map(
                  (e) =>
                      "${lang.reportForStudent} ${e.reportForName} ${lang.fromTeacher} ${e.reportMakerName}",
                )
                .toList() ??
            [];

        var date =
            cubit.getUserReportsEntity?.data
                ?.map(
                  (e) => formatDate(
                    e.createdAt ?? DateTime.now(),
                  ).substring(0, 11),
                )
                .toList() ??
            [];

        return cubit.getUserReportsLoader
            ? const AssignmentsShimmerList()
            : ReportBody(
                cubit: cubit,
                date: date,
                description: date,
                title: title,
                length: cubit.getUserReportsEntity?.data?.length ?? 0,
              );
      case 5:
        return cubit.getFeedbackLoader
            ? const NoteShimmerList()
            : NotesBodyWidget(
                date:
                    (cubit.getUserFeedbackEntities?.data
                        ?.map(
                          (e) => formatDate(
                            e.date ?? DateTime.now(),
                          ).substring(0, 11),
                        )
                        .toList() ??
                    []),
                feedback:
                    (cubit.getUserFeedbackEntities?.data
                        ?.map((e) => e.feedback ?? "")
                        .toList() ??
                    []),
                instructor:
                    (cubit.getUserFeedbackEntities?.data
                        ?.map((e) => e.instructor ?? "")
                        .toList() ??
                    []),
                listLength: cubit.getUserFeedbackEntities?.data?.length ?? 0,
                isReadList: cubit.isReadNote,
                onTap: (index) => cubit.makeFeedbackRead(index),
              );
      default:
        return Text(
          lang.errorOccurred,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: MainColors.onError,
          ),
        );
    }
  }
}

class _StudentTabs extends StatelessWidget {
  // const StudentTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = StudentsCubit.get(context);

    return CustomTabBar(
      controller: cubit.controller!,
      tabs: List.generate(cubit.tabs.length, (index) {
        final isSelected = cubit.controller?.index == index;
        return Text(
          cubit.tabs[index], // يجب ترجمة هذه النصوص في StudentsCubit
          style: MainTextStyle.boldTextStyle(
            fontSize: 12,
            color: isSelected
                ? MainColors.primary
                : MainColors.onSurfaceSecondary,
          ),
        );
      }),
    );
  }
}
