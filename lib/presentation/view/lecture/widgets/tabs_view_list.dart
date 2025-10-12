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
  GetReportsTapsEntity? getSessionReportsEntity,
  GetSessionContentUsingSessionIdEntity? getSessionContentUsingSessionIdEntity,
  GetMySessionsEntity? getSessionsUsingProgramIdEntities,
  GetQuizzesTapsEntity? getProgramQuizzesUsingProgramIdEntities,
  GetAssignmentsTapsEntity? getSessionAssignmentsEntities,
  GetUserFeedbackEntities? getUserFeedbackEntities,
  required List<bool> isReadNote,
  required LectureCubit cubit,
  required StudentsCubit studentCubit,
  required String sessionId,
  required int userId,
}) {
  List<Widget> screens = [
    SessionContentBody(
      sessionId: sessionId,
      getSessionContentUsingSessionIdEntity:
          getSessionContentUsingSessionIdEntity,
    ),
    TimeTable(
      model: getSessionsUsingProgramIdEntities ?? GetMySessionsEntity(),
      separatorPadding: 8.h,
    ),
    ExamBodyWidget(data: getProgramQuizzesUsingProgramIdEntities),
    DeliveriesBodyWidget(data: getSessionAssignmentsEntities, userId: userId),
    ReportBody(
      getSessionReportsEntity: getSessionReportsEntity,
      cubit: studentCubit,
    ),
    NotesBodyWidget(
      cubit: studentCubit,
      getUserFeedbackEntities: getUserFeedbackEntities,
    ),
  ];
  return screens;
}
