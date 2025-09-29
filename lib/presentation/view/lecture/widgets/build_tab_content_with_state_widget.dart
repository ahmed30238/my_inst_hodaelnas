import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/view/lecture/widgets/tabs_view_list.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_timetable_loader_container.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/assignments_shimmer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body_shimmer.dart';
import 'package:flutter/material.dart' hide Badge;
Widget buildTabContentWithState(int tabIndex,LectureCubit cubit,BuildContext context,String sessionId) {
  // التحقق من حالة التحميل لكل تاب
  switch (tabIndex) {
    case 0: // تاب الإحصائيات
      if (cubit.getSessionContentUsingSessionIdLoader) {
        return const ExamBodyShimmerList();
      }
      return tabsView(
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: cubit.isReadNote,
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

    case 1: // تاب المواعيد هتيجي من البرامج
      if (cubit.getSessionsUsingProgramIdLoader) {
        return const LectureTimeTableShimmer();
      }
      return tabsView(
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: cubit.isReadNote,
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
  // return tabsView(
  // sessionId: sessionId,
  // cubit: cubit,context: context,isReadNote: cubit.isReadNote,getProgramQuizzesUsingProgramIdEntities: cubit.getProgramQuizzesUsingProgramIdEntities,getSessionAssignmentsEntities: cubit.getSessionAssignmentsEntities,getSessionContentUsingSessionIdEntity: cubit.getSessionContentUsingSessionIdEntity,getSessionReportsEntity: cubit.getSessionReportsEntity,getSessionsUsingProgramIdEntities: cubit.getSessionsUsingProgramIdEntities,getUserFeedbackEntities: cubit.getUserFeedbackEntities,)[tabIndex];

    case 2: // تاب الامتحانات من البرامج
      if (cubit.getProgramQuizzesUsingProgramIdLoader) {
        return const ExamBodyShimmerList();
      }
      return tabsView(
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: cubit.isReadNote,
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

    case 3: // تاب التسليمات موجودة
      if (cubit.getSessionAssignmentsLoader) {
        return const AssignmentsShimmerList();
      }
      return tabsView(
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: cubit.isReadNote,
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

    case 4: // تاب التقارير موجوة
      if (cubit.getSessionReportsLoader) {
        return const ExamBodyShimmerList();
      }
      return tabsView(
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: cubit.isReadNote,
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

    case 5: // تاب الملاحظات من الطلاب
      if (cubit.getFeedbackLoader) {
        return const ExamBodyShimmerList();
      }
      return tabsView(
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: cubit.isReadNote,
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
        sessionId: sessionId,
        cubit: cubit,
        context: context,
        isReadNote: cubit.isReadNote,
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