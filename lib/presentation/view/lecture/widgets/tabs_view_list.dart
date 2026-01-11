import "package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart";
import "package:eazifly/domain/entities/general_entities/taps_entities/assignments_entity.dart";
import "package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart";
// import "package:eazifly/domain/entities/get_games_entity.dart";
import "package:eazifly/presentation/view/lecture/games_view/games_body.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";

import "../../../../domain/entities/general_entities/taps_entities/quiz_entities.dart";
import "../../../../domain/entities/general_entities/taps_entities/session_list_entities.dart";
import "../../../../domain/entities/get_session_content_using_session_id_entity.dart";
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
  required LectureCubit cubit,
  required StudentsCubit studentCubit,
  required String sessionId,
  required int userId,
  GeneralReportsEntity? getSessionReportsEntity,
  GetSessionContentUsingSessionIdEntity? getSessionContentUsingSessionIdEntity,
  GeneralSessionsListEntity? getSessionsUsingProgramIdEntities,
  GeneralQuizzesListEntity? getProgramQuizzesUsingProgramIdEntities,
  GeneralAssignmentsListEntity? getSessionAssignmentsEntities,
  GeneralFeedbacksListEntities? getUserFeedbackEntities,
  GetAllActivityFoldersEntity? getAllActivityFoldersEntity,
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
      getAllActivityFoldersEntity: getAllActivityFoldersEntity,
      // getGamesEntity: cubit.getGamesEntity,
      // scrollController: cubit.gamesScrollController,
      // availableCategories: cubit.availableCategories,
      // selectedCategory: cubit.selectedCategory,
      // onCategorySelected: (category) {
      //   cubit.selectCategory(category);
      // },
      // onClearFilter: () {
      //   cubit.clearFilter();
      // },
      // filteredGames: cubit.filteredGames,
      // isLoadingMore: cubit.isLoadingMoreGames,
    ),
    TimeTable(
      model: getSessionsUsingProgramIdEntities,
      separatorPadding: 8.h,
      scrollController: cubit.sessionsScrollController,
      isLoadingMore: cubit.isLoadingMoreSessions,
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

List<Widget> notStartedTabsView({
  required BuildContext context,
  required LectureCubit cubit,
  required StudentsCubit studentCubit,
  required String sessionId,
  required int userId,
  GeneralReportsEntity? getSessionReportsEntity,
  GetSessionContentUsingSessionIdEntity? getSessionContentUsingSessionIdEntity,
  GeneralSessionsListEntity? getSessionsUsingProgramIdEntities,
  GeneralQuizzesListEntity? getProgramQuizzesUsingProgramIdEntities,
  GeneralAssignmentsListEntity? getSessionAssignmentsEntities,
  GeneralFeedbacksListEntities? getUserFeedbackEntities,
  GetAllActivityFoldersEntity? getFoldersEntity,
  required List<bool> isReadNote,
}) {
  return [
    GamesBody(
      getAllActivityFoldersEntity: getFoldersEntity,
      // getGamesEntity: cubit.getAllA,
      // scrollController: cubit.gamesScrollController,
      // availableCategories: cubit.availableCategories,
      // selectedCategory: cubit.selectedCategory,
      // onCategorySelected: (category) {
      //   cubit.selectCategory(category);
      // },
      // onClearFilter: () {
      //   cubit.clearFilter();
      // },
      // filteredGames: cubit.filteredGames,
      // isLoadingMore: cubit.isLoadingMoreGames,
    ),
    TimeTable(
      model: getSessionsUsingProgramIdEntities,
      separatorPadding: 8.h,
      scrollController: cubit.sessionsScrollController,
      isLoadingMore: cubit.isLoadingMoreSessions,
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
