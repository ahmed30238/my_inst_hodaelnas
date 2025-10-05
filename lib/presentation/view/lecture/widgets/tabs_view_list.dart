import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";

import "../../../../core/helper_methods/helper_methods.dart";
import "../../../../core/routes/paths.dart";
import "../../../../domain/entities/get_my_sessions.dart";
import "../../../../domain/entities/get_program_quizzes_using_program_id_entities.dart";
import "../../../../domain/entities/get_session_assignment_entities.dart";
import "../../../../domain/entities/get_session_content_using_session_id_entity.dart";
import "../../../../domain/entities/get_session_reports_entities.dart";
import "../../../../domain/entities/get_user_feedback_entities.dart";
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
  GetSessionReportsEntity? getSessionReportsEntity,
  GetSessionContentUsingSessionIdEntity? getSessionContentUsingSessionIdEntity,
  GetMySessionsEntity? getSessionsUsingProgramIdEntities,
  GetProgramQuizzesUsingProgramIdEntities?
  getProgramQuizzesUsingProgramIdEntities,
  GetSessionAssignmentsEntities? getSessionAssignmentsEntities,
  GetUserFeedbackEntities? getUserFeedbackEntities,
  required List<bool> isReadNote,
  required LectureCubit cubit,
  required StudentsCubit studentCubit,
  required String sessionId,
  required int userId,
}) {
  var title =
      getSessionReportsEntity?.data
          ?.map(
            (e) =>
        "تقرير للطالب ${e.reportForName} من المعلم ${e.reportMakerName}",
      )
          .toList() ??
          [];

  var date =
      getSessionReportsEntity?.data
          ?.map(
            (e) => formatDate(e.createdAt ?? DateTime.now()).substring(0, 10),
      )
          .toList() ??
          [];
  List<Widget> screens = [
    SessionContentBody(
      onChanged: (index, val) {
        cubit.addSessionContentAfterSession(sessionId: sessionId, index: index);
      },
      items:
      getSessionContentUsingSessionIdEntity?.data
          ?.map(
            (e) =>
            SessionContentItem(
              name: e.title ?? "",
              duration: e.duration.toString(),
              createdAt: e.createdAt.toString(),
              type: e.type == "required"
                  ? SessionContentType.required
                  : SessionContentType.optional,
              isSelected: cubit.checkedContent,
            ),
      )
          .toList() ??
          [],
    ),
    TimeTable(
      model: getSessionsUsingProgramIdEntities ?? GetMySessionsEntity(),
      separatorPadding: 8.h,
    ),
    ExamBodyWidget(
      onTap: (index) {
        Navigator.pushNamed(
          arguments: {
            "quizId": getProgramQuizzesUsingProgramIdEntities?.data?[index].id,
          },
          context,
          RoutePaths.examViewPath,
        );
      },
      listLength: getProgramQuizzesUsingProgramIdEntities?.data?.length ?? 0,
      state:
      (getProgramQuizzesUsingProgramIdEntities?.data
          ?.map((e) => e.level ?? "اسم الامتحان")
          .toList() ??
          []),
      subTitle:
      (getProgramQuizzesUsingProgramIdEntities?.data
          ?.map((e) => formatDateTime(e.deadline ?? DateTime.now()))
          .toList() ??
          []),
      title:
      (getProgramQuizzesUsingProgramIdEntities?.data
          ?.map((e) => e.title ?? "not yet")
          .toList() ??
          []),

      // model: getProgramQuizzesUsingProgramIdEntities!
    ),
    DeliveriesBodyWidget(
      fullMark: [],
      state:     getSessionAssignmentsEntities?.data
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
      studentMark: [],
      onTap: (index) {
        Navigator.pushNamed(
          context,
          RoutePaths.homeworkEvaluationPath,
          arguments: {"cubit": cubit, "assignmentId": getSessionAssignmentsEntities?.data?[index].id ?? 0},
        );
      },
      listLength: getSessionAssignmentsEntities?.data?.length ?? 0,
      title:
      getSessionAssignmentsEntities?.data
          ?.map((e) => e.title?.toString() ?? "بدون عنوان")
          .toList() ??
          [],
      subTitle:
      getSessionAssignmentsEntities?.data
          ?.map((e) => e.text?.toString() ?? "بدون وصف")
          .toList() ??
          [],
      hasNote:
      getSessionAssignmentsEntities?.data?.map((e) => false).toList() ?? [],
    ),
    ReportBody(
      date: date,
      description: date,
      title: title,
      cubit: studentCubit,
      length: getSessionReportsEntity?.data?.length ?? 0,
    ),
    NotesBodyWidget(
      date:
      (getUserFeedbackEntities?.data
          ?.map(
            (e) => formatDate(e.date ?? DateTime.now()).substring(0, 11),
      )
          .toList() ??
          []),
      feedback:
      (getUserFeedbackEntities?.data
          ?.map((e) => e.feedback ?? "")
          .toList() ??
          []),
      instructor:
      (getUserFeedbackEntities?.data
          ?.map((e) => e.instructor ?? "")
          .toList() ??
          []),
      listLength: getUserFeedbackEntities?.data?.length ?? 0,
      isReadList: isReadNote,
      onTap: (index) {},
    ),
  ];
  return screens;
}
