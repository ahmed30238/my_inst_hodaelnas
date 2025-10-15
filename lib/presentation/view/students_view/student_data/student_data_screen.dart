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
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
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
    // context.read<ChatsCubit>().getOldChats();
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
              onLeadinTap: () => back(context),
            );
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              shrinkWrap: true,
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
                            // fit: BoxFit.,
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
                  builder: (context, state) => SizedBox(
                    height: cubit.controller?.index == 0 ? 600.h : 400.h,
                    child: _StudentTabViews(widget.userId),
                  ),
                ),
              ],
            ),
          ),
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              final user = cubit.userProfileEntities?.data;
              if (cubit.studentsEntities == null) {
                return const CircularProgressIndicator.adaptive();
              }
              return UnderListContainer(
                userId: widget.userId,
                studentId: user?.user?.id.toString() ?? "-1",
                studentImage: user?.user?.image ?? "",
                studentName: "${user?.user?.firstName} ${user?.user?.lastName}",
              );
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
                scrollController: cubit.studentSessionScrollController, // TODO
              );
      case 2:
        return cubit.getQuizzesLoader
            ? const ExamBodyShimmerList()
            : GestureDetector(
                child: ExamBodyWidget(
                  data: cubit.getUserQuizzesEntities,
                  scrollController: ScrollController(),
                  // model: cubit.getUserQuizzesEntities!
                ),
              );
      case 3:
        return cubit.getAssignmentLoader
            ? const AssignmentsShimmerList()
            : DeliveriesBodyWidget(
                data: cubit.getStudentAssignmentEntities,
                userId: userId,
                scrollController: ScrollController(),
              );
      case 4:
        return cubit.getUserReportsLoader
            ? const AssignmentsShimmerList()
            : ReportBody(
                cubit: cubit,
                getSessionReportsEntity: cubit.getUserReportsEntity,
                scrollController: ScrollController(),
              );
      case 5:
        return cubit.getFeedbackLoader
            ? const NoteShimmerList()
            : NotesBodyWidget(
                cubit: cubit,
                getUserFeedbackEntities: cubit.getUserFeedbackEntities,
                scrollController: ScrollController(),
                // onTap: (index) => cubit.makeFeedbackRead(index),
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
          cubit.tabs[index],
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
