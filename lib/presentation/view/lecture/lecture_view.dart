import 'dart:developer';

import 'package:badges/badges.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_tapbar.dart';
import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/enums/lecture_states_enum.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/cancelation_requests/cancelation_requests_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_state.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/build_tab_content_with_state_widget.dart';
import 'package:eazifly/presentation/view/lecture/widgets/ended_session_buttons.dart';
import 'package:eazifly/presentation/view/lecture/widgets/helper_methods.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_data_containers_row_widget.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_data_item.dart';
import 'package:eazifly/presentation/view/lecture/widgets/lecture_link_item.dart';
import 'package:eazifly/presentation/view/lecture/widgets/pending_session_buttons.dart';
import 'package:eazifly/presentation/view/lecture/widgets/started_session_buttons.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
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
  late StudentsCubit studentsCubit;
  late CancelationRequestsCubit cancelationCubit;

  @override
  void initState() {
    super.initState();
    cubit = LectureCubit.get(context);
    cancelationCubit = context.read<CancelationRequestsCubit>();
    studentsCubit = context.read<StudentsCubit>();
    _initializeSession();
  }

  Future<void> _initializeSession() async {
    try {
      await cubit.getSessionDetails(sessionId: widget.sessionId);

      cubit.fillUserId(cubit.usersList[cubit.userIndex].id ?? -1);
      log("user id is ${cubit.usersList[cubit.userIndex].id ?? -1}");

      cubit.initController(vsync: this, sessionId: widget.sessionId);

      bool isStarted =
          cubit.getSessionDetailsEntities?.data?.status?.key ==
          LectureStatesEnum.started.requestValue;

      await cancelationCubit.getCancelationRequests();

      await Future.wait([
        Future.delayed(Duration.zero, () {
          if (isStarted) {
            cubit.getSessionContentUsingSessionId(sessionId: widget.sessionId);
          } else {
            cubit.getCancelSessionReason();
            cubit.getGames(programId: cubit.currentProgramId);
          }
        }),
      ]);
    } catch (e) {
      log("Error initializing session: $e");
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
              ? CustomAppBar(mainTitle: '', leadingText: '')
              : CustomAppBar(
                  mainTitle:
                      cubit.getSessionDetailsEntities?.data?.programTitle ?? "",
                  leadingText: lang.schedule,
                  isCenterTitle: true,
                  leadingCustomWidth: 85.w,
                  onLeadinTap: () {
                    cubit.resetSessionDetails();
                    back(context);
                  },
                ),
        ),
      ),
      body: BlocBuilder<LectureCubit, LectureState>(
        builder: (context, state) {
          return ListView(
            physics: BouncingScrollPhysics(),
            shrinkWrap: true,
            children: [
              10.ph,
              LectureDataContainersRowWidget(cubit: cubit),
              24.ph,
              BlocBuilder<LectureCubit, LectureState>(
                builder: (context, state) {
                  if (cubit.getSessionDetailsEntities?.data?.status?.key ==
                          LectureStatesEnum.pending.requestValue ||
                      cubit.getSessionDetailsEntities?.data?.status?.key ==
                          LectureStatesEnum.started.requestValue) {
                    var model = cubit.getSessionDetailsEntities?.data;
                    final timeMessage = gettingSessionTimeMessage(
                      context: context,
                      sessionId: widget.sessionId,
                      model: model,
                    );

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        LectureData(
                          remainingTimeToLecture: timeMessage,
                          host: model?.host ?? "",
                        ),
                        16.pw,
                        LectureLink(model: model!),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
              16.ph,
              BlocBuilder<LectureCubit, LectureState>(
                bloc: cubit,
                builder: (context, state) {
                  var model = cubit.getSessionDetailsEntities?.data;
                  bool isVisible =
                      model?.status?.key !=
                          LectureStatesEnum.finished.requestValue &&
                      model?.status?.key !=
                          LectureStatesEnum.canceled.requestValue &&
                      model?.status?.key !=
                          LectureStatesEnum.missed.requestValue;

                  bool started =
                      model?.status?.key ==
                      LectureStatesEnum.started.requestValue;
                  bool pending =
                      model?.status?.key ==
                      LectureStatesEnum.pending.requestValue;
                  bool ended =
                      model?.status?.key ==
                      LectureStatesEnum.ended.requestValue;

                  bool isThereRequestToCancelThisSession = context
                      .read<CancelationRequestsCubit>()
                      .pendingCancelledSessions
                      .any(
                        (element) =>
                            element.session?.id == widget.sessionId &&
                            element.status ==
                                LectureStatesEnum.pending.requestValue,
                      );

                  return isVisible
                      ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15.w),
                          child: started
                              ? StartedSessionButtons(
                                  sessionId: widget.sessionId,
                                  model: model,
                                )
                              : pending
                              ? PendingSessionButtons(
                                  isThereRequestToCancelThisSession:
                                      isThereRequestToCancelThisSession,
                                  sessionId: widget.sessionId,
                                  cubit: cubit,
                                  model: model,
                                )
                              : ended
                              ? EndedSessionButtons(
                                  cubit: cubit,
                                  sessionId: widget.sessionId,
                                  model: model,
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
                  bool isStarted =
                      cubit.getSessionDetailsEntities?.data?.status?.key ==
                      LectureStatesEnum.started.requestValue;
                  final length = isStarted
                      ? cubit.tabs.length
                      : cubit.notStartedTabs.length;
                  return CustomTabBar(
                    controller: cubit.controller!,
                    tabs: List.generate(length, (index) {
                      bool isSelected = cubit.controller?.index == index;
                      bool allNotesRead = StudentsCubit.get(
                        context,
                      ).isReadNote.every((element) => element);

                      bool isLoading = false;
                      switch (index) {
                        case 0:
                          isLoading = isStarted
                              ? cubit.getSessionContentUsingSessionIdLoader
                              : cubit.getGamesLoader;
                          break;
                        case 1:
                          isLoading = isStarted
                              ? cubit.getGamesLoader
                              : cubit.getSessionsUsingProgramIdLoader;
                          break;
                        case 2:
                          isLoading = isStarted
                              ? cubit.getSessionsUsingProgramIdLoader
                              : cubit.getProgramQuizzesUsingProgramIdLoader;
                          break;
                        case 3:
                          isLoading = isStarted
                              ? cubit.getProgramQuizzesUsingProgramIdLoader
                              : cubit.getSessionAssignmentsLoader;
                          break;
                        case 4:
                          isLoading = isStarted
                              ? cubit.getSessionAssignmentsLoader
                              : cubit.getSessionReportsLoader;
                          break;
                        case 5:
                          isLoading = isStarted
                              ? cubit.getSessionReportsLoader
                              : cubit.getFeedbackLoader;
                          break;
                        case 6:
                          if (isStarted) {
                            isLoading = cubit.getFeedbackLoader;
                          }
                          break;
                      }

                      Widget tabWidget = Text(
                        !isStarted
                            ? cubit.notStartedTabs[index]
                            : cubit.tabs[index],
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                          color: isSelected
                              ? MainColors.primary
                              : MainColors.onSurfaceSecondary,
                        ),
                      );

                      if (isLoading && isSelected) {
                        tabWidget = Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 12.w,
                              height: 12.h,
                              child: CircularProgressIndicator.adaptive(
                                strokeWidth: 2,
                              ),
                            ),
                            8.pw,
                            tabWidget,
                          ],
                        );
                      }

                      int notesIndex = isStarted ? 6 : 5;
                      return index == notesIndex
                          ? Badge(
                              showBadge: !allNotesRead,
                              position: BadgePosition.topEnd(
                                top: -10.h,
                                end: -2.w,
                              ),
                              child: tabWidget,
                            )
                          : tabWidget;
                    }),
                  );
                },
              ),
              8.ph,
              BlocBuilder(
                bloc: cubit,
                builder: (context, states) {
                  return SizedBox(
                    height: 400.h,
                    child: buildTabContentWithState(
                      cubit.controller!.index,
                      cubit,
                      context,
                      widget.sessionId.toString(),
                      studentsCubit,
                      cubit.userId,
                    ),
                  );
                },
              ),
              8.ph,
            ],
          );
        },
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
