import "package:eazifly/domain/entities/get_games_entity.dart";
import "package:eazifly/presentation/view/lecture/games_view/games_body.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "../../../../domain/entities/get_my_sessions.dart";
import "../../../../domain/entities/get_session_content_using_session_id_entity.dart";
import "../../../../domain/entities/get_student_assignment_entities.dart";
import "../../../../domain/entities/get_user_feedback_entities.dart";
import "../../../../domain/entities/get_user_quizzes_entities.dart";
import "../../../../domain/entities/get_user_reports_entities.dart";
import "../../../controller/lecture/lecture_cubit.dart";
import "../../../controller/students/students_cubit.dart";
import "../../improvement/student_data_view/widgets/student_appointment_view.dart";
import "../../students_view/student_data/widget/deliveries_body.dart";
import "../../students_view/student_data/widget/exam_body.dart";
import "../../students_view/student_data/widget/notes_body.dart";
import "../../students_view/student_data/widget/report_body.dart";
import "../session_content_body/session_content_body.dart";

List<Widget> tabsView({
  required BuildContext context,
  required LectureCubit cubit,
  required StudentsCubit studentCubit,
  required String sessionId,
  required int userId,
  GetReportsTapsEntity? getSessionReportsEntity,
  GetSessionContentUsingSessionIdEntity? getSessionContentUsingSessionIdEntity,
  GetMySessionsEntity? getSessionsUsingProgramIdEntities,
  GetQuizzesTapsEntity? getProgramQuizzesUsingProgramIdEntities,
  GetAssignmentsTapsEntity? getSessionAssignmentsEntities,
  GetUserFeedbackEntities? getUserFeedbackEntities,
  GetGamesEntity? getGamesEntity,
  required List<bool> isReadNote,
}) {
  return [
    SessionContentBody(
      sessionId: sessionId,
      scrollController: cubit.sessionContentScrollController,
      getSessionContentUsingSessionIdEntity:
          getSessionContentUsingSessionIdEntity,
    ),
    GamesBody(
      scrollController: cubit.gamesScrollController,
      getGamesEntity: getGamesEntity,
      availableTitles: cubit.availableTitles,
      selectedTitle: cubit.selectedTitle,
      filteredGames: cubit.filteredGames,
      onTitleSelected: (title) => cubit.selectTitle(title),
      onClearFilter: () => cubit.clearFilter(),
    ),
    TimeTable(
      model: getSessionsUsingProgramIdEntities,
      separatorPadding: 8.h,
      scrollController: cubit.sessionsScrollController,
    ),
    ExamBodyWidget(
      data: getProgramQuizzesUsingProgramIdEntities,
      scrollController: cubit.quizzesScrollController,
    ),
    DeliveriesBodyWidget(
      data: getSessionAssignmentsEntities,
      userId: userId,
      scrollController: cubit.assignmentsScrollController,
    ),
    ReportBody(
      getSessionReportsEntity: getSessionReportsEntity,
      cubit: studentCubit,
      scrollController: cubit.reportsScrollController,
    ),
    NotesBodyWidget(
      cubit: studentCubit,
      getUserFeedbackEntities: getUserFeedbackEntities,
      scrollController: cubit.feedbackScrollController,
    ),
  ];
}
