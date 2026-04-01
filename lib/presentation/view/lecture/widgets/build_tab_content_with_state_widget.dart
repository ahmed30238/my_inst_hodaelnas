import 'package:eazifly/presentation/view/lecture/widgets/tabs_view_list.dart';
import 'package:flutter/material.dart';
import '../../../../core/enums/lecture_states_enum.dart';
import '../../../controller/lecture/lecture_cubit.dart';
import '../../../controller/students/students_cubit.dart';
import '../../students_view/student_data/widget/exam_body_shimmer.dart';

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
      break;

    case 1:
      if (cubit.activityFoldersLoading) {
        return const ExamBodyShimmerList();
      }
      break;

    case 2:
      if (cubit.getSessionsUsingProgramIdLoader) {
        return const ExamBodyShimmerList();
      }
      break;

    case 3:
      if (cubit.getProgramQuizzesUsingProgramIdLoader) {
        return const ExamBodyShimmerList();
      }
      break;

    case 4:
      if (cubit.getSessionAssignmentsLoader) {
        return const ExamBodyShimmerList();
      }
      break;

    case 5:
      if (cubit.getSessionReportsLoader) {
        return const ExamBodyShimmerList();
      }
      break;

    case 6:
      if (cubit.getFeedbackLoader) {
        return const ExamBodyShimmerList();
      }
      break;
  }
  bool isStarted =
      cubit.getSessionDetailsEntities?.data?.status?.key ==
      LectureStatesEnum.started.requestValue;
  return isStarted
      ? tabsView(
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
          getAllActivityFoldersEntity: cubit.activityFoldersEntity,
        )[tabIndex]
      : notStartedTabsView(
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
          getFoldersEntity: cubit.activityFoldersEntity,
        )[tabIndex];
}
