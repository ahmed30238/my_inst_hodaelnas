import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/tabs_view_list.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_timetable_loader_container.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/assignments_shimmer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body_shimmer.dart';
import 'package:flutter/material.dart' hide Badge;

Widget buildTabContentWithState(
  int tabIndex,
  LectureCubit cubit,
  BuildContext context,
  String sessionId,
  StudentsCubit studentCubit,
  int userId,
) {
  switch (tabIndex) {
    case 0:
      if (cubit.getSessionContentUsingSessionIdLoader) {
        return const ExamBodyShimmerList();
      }
      return tabsView(
        userId: userId,
        studentCubit: studentCubit,
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: studentCubit.isReadNote,
        getProgramQuizzesUsingProgramIdEntities:
            cubit.getProgramQuizzesUsingProgramIdEntities,
        getSessionAssignmentsEntities: cubit.getSessionAssignmentsEntities,
        getSessionContentUsingSessionIdEntity:
            cubit.getSessionContentUsingSessionIdEntity,
        getSessionReportsEntity: cubit.getSessionReportsEntity,
        getSessionsUsingProgramIdEntities:
            cubit.getSessionsUsingProgramIdEntities,
        getUserFeedbackEntities: cubit.getUserFeedbackEntities,
      )[tabIndex];
    case 1:
      if (cubit.getGamesLoader) {
        return const ExamBodyShimmerList();
      }
      return tabsView(
        userId: userId,
        studentCubit: studentCubit,
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: studentCubit.isReadNote,
        getGamesEntity: cubit.getGamesEntity,
        getProgramQuizzesUsingProgramIdEntities:
            cubit.getProgramQuizzesUsingProgramIdEntities,
        getSessionAssignmentsEntities: cubit.getSessionAssignmentsEntities,
        getSessionContentUsingSessionIdEntity:
            cubit.getSessionContentUsingSessionIdEntity,
        getSessionReportsEntity: cubit.getSessionReportsEntity,
        getSessionsUsingProgramIdEntities:
            cubit.getSessionsUsingProgramIdEntities,
        getUserFeedbackEntities: cubit.getUserFeedbackEntities,
      )[tabIndex];

    case 2:
      if (cubit.getSessionsUsingProgramIdLoader) {
        return const LectureTimeTableShimmer();
      }
      return tabsView(
        userId: userId,
        studentCubit: studentCubit,
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: studentCubit.isReadNote,
        getProgramQuizzesUsingProgramIdEntities:
            cubit.getProgramQuizzesUsingProgramIdEntities,
        getSessionAssignmentsEntities: cubit.getSessionAssignmentsEntities,
        getSessionContentUsingSessionIdEntity:
            cubit.getSessionContentUsingSessionIdEntity,
        getSessionReportsEntity: cubit.getSessionReportsEntity,
        getSessionsUsingProgramIdEntities:
            cubit.getSessionsUsingProgramIdEntities,
        getUserFeedbackEntities: cubit.getUserFeedbackEntities,
      )[tabIndex];

    case 3:
      if (cubit.getProgramQuizzesUsingProgramIdLoader) {
        return const ExamBodyShimmerList();
      }
      return tabsView(
        userId: userId,
        studentCubit: studentCubit,
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: studentCubit.isReadNote,
        getProgramQuizzesUsingProgramIdEntities:
            cubit.getProgramQuizzesUsingProgramIdEntities,
        getSessionAssignmentsEntities: cubit.getSessionAssignmentsEntities,
        getSessionContentUsingSessionIdEntity:
            cubit.getSessionContentUsingSessionIdEntity,
        getSessionReportsEntity: cubit.getSessionReportsEntity,
        getSessionsUsingProgramIdEntities:
            cubit.getSessionsUsingProgramIdEntities,
        getUserFeedbackEntities: cubit.getUserFeedbackEntities,
      )[tabIndex];

    case 4:
      if (cubit.getSessionAssignmentsLoader) {
        return const AssignmentsShimmerList();
      }
      return tabsView(
        userId: userId,
        studentCubit: studentCubit,
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: studentCubit.isReadNote,
        getProgramQuizzesUsingProgramIdEntities:
            cubit.getProgramQuizzesUsingProgramIdEntities,
        getSessionAssignmentsEntities: cubit.getSessionAssignmentsEntities,
        getSessionContentUsingSessionIdEntity:
            cubit.getSessionContentUsingSessionIdEntity,
        getSessionReportsEntity: cubit.getSessionReportsEntity,
        getSessionsUsingProgramIdEntities:
            cubit.getSessionsUsingProgramIdEntities,
        getUserFeedbackEntities: cubit.getUserFeedbackEntities,
      )[tabIndex];

    case 5:
      if (cubit.getSessionReportsLoader) {
        return const ExamBodyShimmerList();
      }
      return tabsView(
        userId: userId,
        studentCubit: studentCubit,
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: studentCubit.isReadNote,
        getProgramQuizzesUsingProgramIdEntities:
            cubit.getProgramQuizzesUsingProgramIdEntities,
        getSessionAssignmentsEntities: cubit.getSessionAssignmentsEntities,
        getSessionContentUsingSessionIdEntity:
            cubit.getSessionContentUsingSessionIdEntity,
        getSessionReportsEntity: cubit.getSessionReportsEntity,
        getSessionsUsingProgramIdEntities:
            cubit.getSessionsUsingProgramIdEntities,
        getUserFeedbackEntities: cubit.getUserFeedbackEntities,
      )[tabIndex];

    case 6:
      if (cubit.getFeedbackLoader) {
        return const ExamBodyShimmerList();
      }
      return tabsView(
        userId: userId,
        studentCubit: studentCubit,
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: studentCubit.isReadNote,
        getProgramQuizzesUsingProgramIdEntities:
            cubit.getProgramQuizzesUsingProgramIdEntities,
        getSessionAssignmentsEntities: cubit.getSessionAssignmentsEntities,
        getSessionContentUsingSessionIdEntity:
            cubit.getSessionContentUsingSessionIdEntity,
        getSessionReportsEntity: cubit.getSessionReportsEntity,
        getSessionsUsingProgramIdEntities:
            cubit.getSessionsUsingProgramIdEntities,
        getUserFeedbackEntities: cubit.getUserFeedbackEntities,
      )[tabIndex];

    default:
      return tabsView(
        userId: userId,
        studentCubit: studentCubit,
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: studentCubit.isReadNote,
        getProgramQuizzesUsingProgramIdEntities:
            cubit.getProgramQuizzesUsingProgramIdEntities,
        getSessionAssignmentsEntities: cubit.getSessionAssignmentsEntities,
        getSessionContentUsingSessionIdEntity:
            cubit.getSessionContentUsingSessionIdEntity,
        getSessionReportsEntity: cubit.getSessionReportsEntity,
        getSessionsUsingProgramIdEntities:
            cubit.getSessionsUsingProgramIdEntities,
        getUserFeedbackEntities: cubit.getUserFeedbackEntities,
      )[tabIndex];
  }
}
