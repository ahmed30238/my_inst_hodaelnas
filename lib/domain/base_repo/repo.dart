import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/core/no_return_data_model/no_return_data_entity.dart';
import 'package:eazifly/data/models/auth/chane_password_tojson.dart';
import 'package:eazifly/data/models/auth/update_profile_tojson.dart';
import 'package:eazifly/data/models/balance/post_withdraw_request_to_json.dart';
import 'package:eazifly/data/models/chat_model/check_chat_tojson.dart';
import 'package:eazifly/data/models/chat_model/send_messages_tojson.dart';
import 'package:eazifly/data/models/general_models/taps_models/quiz_model.dart';
import 'package:eazifly/data/models/home/change_session_status/change_session_status_tojson.dart';
import 'package:eazifly/data/models/instructor_availability_model.dart';
import 'package:eazifly/data/models/payment_methods/assign_payment_method_tojson.dart';
import 'package:eazifly/data/models/quiz/assign_user_to_quiz_model.dart';
import 'package:eazifly/data/models/quiz/post_quiz_model.dart';
import 'package:eazifly/data/models/quiz/post_quiz_with_new_question_tojson.dart';
import 'package:eazifly/data/models/quiz/qustion/post_qusetion.dart';
import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/correct_user_assignment_tojson.dart';
import 'package:eazifly/data/models/sessions/assignment/store_assignment_tojson.dart';
import 'package:eazifly/data/models/sessions/reports/post_report_tojson.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/domain/entities/activities/files/get_all_files_entity.dart';
import 'package:eazifly/domain/entities/activities/files/get_file_by_id_entity.dart';
import 'package:eazifly/domain/entities/activities/flashcards/get_all_flashcards_entity.dart';
import 'package:eazifly/domain/entities/activities/flashcards/get_flashcard_by_id.dart';
import 'package:eazifly/domain/entities/activities/get_activity_by_id_entity.dart';
import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';
import 'package:eazifly/domain/entities/activities/get_allactivities_entity.dart';
import 'package:eazifly/domain/entities/activities/get_folder_by_id_entity.dart';
import 'package:eazifly/domain/entities/activities/search/search_activity_and_folders_entity.dart';
import 'package:eazifly/domain/entities/activities/word_wall/get_all_word_wall.dart';
import 'package:eazifly/domain/entities/activities/word_wall/get_word_wall_by_id_entiy.dart';
import 'package:eazifly/domain/entities/add_instructor_new_host_entities.dart';
import 'package:eazifly/domain/entities/assign_favourite_payment_method_entity.dart';
import 'package:eazifly/domain/entities/assign_payment_method_entities.dart';
import 'package:eazifly/domain/entities/assign_users_to_quiz_entities.dart';
import 'package:eazifly/domain/entities/change_password_entities.dart';
import 'package:eazifly/domain/entities/change_question_status_entities.dart';
import 'package:eazifly/domain/entities/change_session_status_entity.dart';
import 'package:eazifly/domain/entities/check_chat_entity.dart';
import 'package:eazifly/domain/entities/correct_user_assignment_entities.dart';
import 'package:eazifly/domain/entities/delete_assigned_payment_method_entity.dart';
import 'package:eazifly/domain/entities/delete_feedback_entities.dart';
import 'package:eazifly/domain/entities/destroy_availability_time_entities.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/assignments_entity.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/session_list_entities.dart';
import 'package:eazifly/domain/entities/get_assigned_payment_methods_entity.dart';
import 'package:eazifly/domain/entities/get_assignment_details_entities.dart';
import 'package:eazifly/domain/entities/get_availability_entities.dart';
import 'package:eazifly/domain/entities/get_available_payment_method_entities.dart';
import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
import 'package:eazifly/domain/entities/get_cancelation_requests_entities.dart';
import 'package:eazifly/domain/entities/get_games_categories.dart';
import 'package:eazifly/domain/entities/get_games_entity.dart';
import 'package:eazifly/domain/entities/get_home_quizzes_entities.dart';
import 'package:eazifly/domain/entities/get_instructor_max_gender_age_entities.dart';
import 'package:eazifly/domain/entities/get_latest_notifications_entities.dart';
import 'package:eazifly/domain/entities/get_meeting_url_entity.dart';
import 'package:eazifly/domain/entities/get_messages_entities.dart';
import 'package:eazifly/domain/entities/get_my_requests_entities.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:eazifly/domain/entities/get_old_chats_entities.dart';
import 'package:eazifly/domain/entities/get_pending_links_entity.dart';
import 'package:eazifly/domain/entities/get_program_details_entities.dart';
import 'package:eazifly/domain/entities/get_program_question_entities.dart';
import 'package:eazifly/domain/entities/get_program_users_entities.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:eazifly/domain/entities/get_questions_entities.dart';
import 'package:eazifly/domain/entities/get_quiz_entities.dart';
import 'package:eazifly/domain/entities/get_quiz_users_answers_entities.dart';
import 'package:eazifly/domain/entities/get_report_questions_entities.dart';
import 'package:eazifly/domain/entities/get_request_to_cancel_session_entities.dart';
import 'package:eazifly/domain/entities/get_session_assignment.dart';
import 'package:eazifly/domain/entities/get_session_content_using_session_id_entity.dart';
import 'package:eazifly/domain/entities/get_session_details_entities.dart';
import 'package:eazifly/domain/entities/get_user_assignment_entities.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/instructor_availability_time_entities.dart';
import 'package:eazifly/domain/entities/login_entities.dart';
import 'package:eazifly/domain/entities/make_feedback_read_entities.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:eazifly/domain/entities/post_feedback_entities.dart';
import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:eazifly/domain/entities/post_quiz_entities.dart';
import 'package:eazifly/domain/entities/post_quiz_with_new_question_entities.dart';
import 'package:eazifly/domain/entities/post_session_assignment_entities.dart';
import 'package:eazifly/domain/entities/post_sessoin_report_entities.dart';
import 'package:eazifly/domain/entities/post_withdraw_request_entities.dart';
import 'package:eazifly/domain/entities/read_notification_entities.dart';
import 'package:eazifly/domain/entities/regenerate_quiz_entities.dart';
import 'package:eazifly/domain/entities/send_messages_entities.dart';
import 'package:eazifly/domain/entities/show_all_hosts_entities.dart';
import 'package:eazifly/domain/entities/show_instructor_profile_entities.dart';
import 'package:eazifly/domain/entities/show_user_profile_entities.dart';
import 'package:eazifly/domain/entities/update_fcm_token_entity.dart';
import 'package:eazifly/domain/entities/update_profile_entities.dart';
import 'package:eazifly/domain/entities/update_question_entities.dart';
import 'package:eazifly/domain/entities/update_session_assignment_entities.dart';

import '../../data/models/auth/login_tojson.dart';
import '../../data/models/hosts/add_instructor_new_host_tojson.dart';
import '../../data/models/instructor_max_gender_age/update_instructor_max_gender_age_to_json.dart';
import '../../data/models/sessions/add_meeting_session_content_to_json.dart';
import '../../data/models/sessions/rate_meeting_session/rate_meting_session_to_json.dart';
import '../entities/change_session_status_to_started_entity.dart';
import '../entities/get_rate_options_entity.dart';
import '../entities/show_report_questions_entity.dart';

abstract class BaseRepository {
  Future<Either<Failure, GeneralReportsEntity>> getUserReports({
    required int userId,
    required int perPage,
    required int currentPage,
  });

  Future<Either<Failure, GetRateOptionsEntity>> getRateOptions();

  Future<Either<Failure, LoginEntities>> login({required LoginToJson data});

  Future<Either<Failure, GeneralSessionsListEntity>> getMySession({
    String? date,
    required int perPage,
    required int currentPage,
  });

  Future<Either<Failure, GetMyStudentsEntity>> getMyStudents({
    required int currentPage,
    required int perPage,
    String? name,
    String? phone,
  });

  Future<Either<Failure, GetProgramsEntity>> getPrograms({
    required bool isFilter,
    String? title,
  });

  Future<Either<Failure, GetProgramDetailsEntity>> getProgramDetails({
    required int programId,
  });

  Future<Either<Failure, ShowUserProfileEntities>> showUserProfile({
    required int userId,
    required int programId,
  });

  Future<Either<Failure, GeneralFeedbacksListEntities>> getUserFeedback({
    required int userId,
  });

  Future<Either<Failure, PostFeedbackEntities>> postFeedback({
    required int userId,
    required String feedback,
  });

  Future<Either<Failure, DeleteFeedbackEntities>> deleteFeedback({
    required int feedBackId,
  });

  Future<Either<Failure, GetQuestionsEntities>> getQuestions({
    required int questionId,
  });

  Future<Either<Failure, PostQuestionEntities>> postQuestions({
    required QuestionDataToJson data,
  });

  Future<Either<Failure, UpdateQuestionEntities>> updateQuestions({
    required QuestionDataToJson data,
    required int questionId,
  });

  Future<Either<Failure, ChangeQuestionStatusEntities>> changeQuestionsStatus({
    required int questionId,
    required String status,
  });

  Future<Either<Failure, GetProgramQuestionEntities>> getProgramQuestions({
    required int programId,
  });

  Future<Either<Failure, PostQuizDataEntities>> postQuiz({
    required PostQuizDataToJson data,
  });

  Future<Either<Failure, RegenerateQuizEntities>> regenerateQuiz({
    required int quizId,
  });

  Future<Either<Failure, GetUserAssignmentEntities>> getUserAssignment();

  Future<Either<Failure, GetSessionAssignmentEntities>> getSessionAssignment({
    required int sessionId,
  });

  Future<Either<Failure, GetCancelSessionReasonEntities>>
  getCancelSessionReason();

  Future<Either<Failure, CorrectUserAssignmentEntities>> correctUserAssignment({
    required CorrectUserAssignmentTojson data,
    required int assignmentId,
  });

  Future<Either<Failure, PostSessionAssignmentEntities>> postSessionAssignment({
    required PostSessionAssignmentTojson data,
  });

  Future<Either<Failure, UpdateSessionAssignmentEntities>>
  updateSessionAssignment({
    required PostSessionAssignmentTojson data,
    required int assignmentId,
  });

  Future<Either<Failure, GetHomeQuizzesEntities>> getHomeQuizzes({
    required int currentPage,
    required int perPage,
  });

  Future<Either<Failure, GetSessionDetailsEntities>> getSessionDetails({
    required int sessionId,
  });

  Future<Either<Failure, GeneralSessionsListEntity>> getSessionsUsingProgramId({
    required int programId,
    required int currentPage,
    required int perPage,
  });

  Future<Either<Failure, GeneralQuizzesListModel>> getQuizzesUsingProgramId({
    required int programId,
  });

  Future<Either<Failure, GeneralQuizzesListModel>> getUserQuizzes({
    required int programId,
    required int userId,
  });

  Future<Either<Failure, GeneralAssignmentsListEntity>> getStudentAssignment({
    required int programId,
    required int userId,
  });

  Future<Either<Failure, GetQuizEntities>> getQuiz({required int quizId});

  Future<Either<Failure, PostCancelSessionEntities>> postCancelSession({
    required PostCancelSessionToJson data,
  });

  Future<Either<Failure, GeneralSessionsListEntity>> getUserSessions({
    required int userId,
    required int programId,
    required int currentPage,
    required int perPage,
  });

  Future<Either<Failure, GetAvailablePaymentMethodsEntity>>
  getAvailablePaymentMethod();

  Future<Either<Failure, AssignPaymentMethodEntities>> assignPaymentMethod({
    required AssignPaymentMethodTojson data,
  });

  Future<Either<Failure, DestroyAvailabilityTimeEntities>>
  destroyAvailabilityTime({required int timeSlotId});

  Future<Either<Failure, InstructorAvailabilityEntities>>
  instructorAvailability({required PostAvailabilityTimeDataToJson data});

  Future<Either<Failure, GetMyRequestsEntities>> getMyRequests();

  Future<Either<Failure, PostWithdrawRequestEntities>> postWithdrawRequest({
    required PostWithdrawRequestToJson data,
  });

  Future<Either<Failure, MakeFeedbackReadEntities>> makeFeedBackRead({
    required int feedbackId,
  });

  Future<Either<Failure, GetAvailabilityEntities>> getAvailability();

  Future<Either<Failure, UpdateFcmTokenEntity>> updateFcmToken({
    required String fcmToken,
  });

  Future<Either<Failure, PostQuizWithNewQuestionEntities>>
  postQuizWithNewQuestion({required PostQuizWithNewQuestionTojson data});

  Future<Either<Failure, GetAssignmentDetailsEntities>> getAssignmentDetails({
    required int assignmentId,
  });

  Future<Either<Failure, GetLatestNotificationsEntities>>
  getLatestNotification({required String type, required int offset});

  Future<Either<Failure, ReadNotificationEntities>> readNotification({
    required int notificationId,
  });

  Future<Either<Failure, GetMessagesEntities>> getMessages({
    required int chatId,
    required int offset,
  });

  Future<Either<Failure, SendMessagesEntities>> sendMessages({
    required SendMessagesTojson data,
  });

  Future<Either<Failure, GetOldChatsEntities>> getOldChats({
    required String type,
    required String chatType,
  });

  Future<Either<Failure, GetProgramUsersEntities>> getProgramUsers({
    required int programId,
    required int perPage,
    required int currentPage,
    String? name,
    String? phone,
  });

  Future<Either<Failure, AssignUsersToQuizEntities>> assignUsersToQuiz({
    required AssignUsersToQuizToJson data,
  });

  Future<Either<Failure, ChangePasswordEntity>> changePassword({
    required ChangePasswordTojson data,
  });

  Future<Either<Failure, UpdateProfileEntity>> updateProfile({
    required UpdateProfileTojson data,
  });

  Future<Either<Failure, GetRequestToCancelSessionEntities>>
  getRequestToCancelSession();

  Future<Either<Failure, GeneralAssignmentsListEntity>> getSessionAssignments({
    required int sessionId,
  });

  Future<Either<Failure, GetReportQuestionsEntity>> getReportQuestions({
    required int perPage,
    required int currentPage,
    required int programId,
  });

  Future<Either<Failure, PostSessionReportEntity>> postSessionReport({
    required ReportDataToJson data,
  });

  Future<Either<Failure, GeneralReportsEntity>> getSessionReports({
    required int sessionId,
  });

  Future<Either<Failure, CheckChatEntity>> checkChat({
    required CheckChatTojson data,
  });

  Future<Either<Failure, GetQuizUsersAnswersEntity>> getQuizUsersAnswer({
    required int quizId,
  });

  Future<Either<Failure, GetCancelationRequestsEntity>>
  getCancelationRequests();

  Future<Either<Failure, GetAssignedPaymentMethodsEntity>>
  getAssignedPaymentMethods();

  Future<Either<Failure, DeleteAssignedPaymentMethodEntity>>
  deleteAssigedPaymentMethod({required int paymentMethodId});

  Future<Either<Failure, AssignFavouritePaymentMethodEntity>>
  assignFavouritePaymentethod({required int paymentMethodId});

  Future<Either<Failure, ShowAllHostsEntities>> showAllHosts();

  Future<Either<Failure, ShowInstructorProfileEntities>> showInstructorProfile({
    required int instructorId,
  });

  Future<Either<Failure, AddInstructorNewHostEntities>> addInstructorNewHost({
    required AddInstructorNewHostToJson data,
  });

  Future<Either<Failure, GetSessionContentUsingSessionIdEntity>>
  getSessionContentUsingSessionId({required int sessionId});

  Future<Either<Failure, NoReturnDataEntity>>
  addMeetingSessionContentAfterSession({
    required AddMeetingSessionContentAfterSessionToJson data,
  });

  Future<Either<Failure, GetInstructorMaxGenderAgeEntity>>
  getInstructorMaxGenderAge({required int instructorId});

  Future<Either<Failure, GetInstructorMaxGenderAgeEntity>>
  updateInstructorMaxGenderAge({
    required UpdateInstructorMaxGenderAgeToJson data,
  });

  Future<Either<Failure, ShowReportQuestionsEntity>> showReportQuestions({
    required String reportMakerType,
    required String reportForType,
    required int reportMakerId,
    required int reportForId,
    required int meetingSessionId,
  });

  Future<Either<Failure, ChangeSessionStatusToStartedEntity>>
  changeSessionStatusToStarted({required ChangeSessionStatusToJson data});

  Future<Either<Failure, ChangeSessionStatusEntity>>
  changeSessionStatusToEnded({required ChangeSessionStatusToJson data});

  Future<Either<Failure, ChangeSessionStatusEntity>>
  changeSessionStatusToMissed({required ChangeSessionStatusToJson data});

  Future<Either<Failure, GetGamesEntity>> getGames({
    required int programId,
    required int perPage,
    required int currentPage,
  });

  Future<Either<Failure, GetGamesCategoriesEntity>> getGamesCategories({
    required int perPage,
    required int currentPage,
  });

  Future<Either<Failure, GetMeetingUrlEntity>> getMeetingUrl({
    required int sessionId,
  });

  Future<Either<Failure, GetPendingLinksEntity>> getPendingLinks({
    String? status,
    required int currentPage,
    required int perPage,
  });

  Future<Either<Failure, NoReturnDataEntity>> rateMeetingSession({
    required RateMeetingSessionToJson data,
  });

  /// ACTIVITIES
  Future<Either<Failure, GetAllActivityFoldersEntity>> getAllActivityFolders({
    String? search,
  });
  Future<Either<Failure, GetFolderByIdEntity>> getFolderById({
    required int folderId,
  });
  Future<Either<Failure, GetAllActivitiesEntity>> getAllActivities({
    required int currentPage,
    required int perPage,
  });
  Future<Either<Failure, GetActivityByIdEntity>> getActivityById({
    required int activityId,
  });
  Future<Either<Failure, GetWordWallByIdEntity>> getWordWallById({
    required int wordWallId,
  });
  Future<Either<Failure, GetAllWordWallEntity>> getAllWordWall({
    required int currentPage,
    required int perPage,
  });
  Future<Either<Failure, GetFlashCardByIdEntity>> getFlashCardById({
    required int flashCardId,
  });
  Future<Either<Failure, GetAllFlashCardsEntity>> getAllFlashCard({
    required int currentPage,
    required int perPage,
  });
  Future<Either<Failure, GetFileByIdEntity>> getFileById({required int fileId});
  Future<Either<Failure, GetAllFilesEntity>> getAllFiles({
    required int currentPage,
    required int perPage,
  });
  Future<Either<Failure, SearchActivityAndFoldersEntity>>
  searchActivityAndFolders({required String search});
  Future<Either<Failure, NoReturnDataEntity>> assignUserToActivity({
    required int activityId,
    required List<int> userIds,
  });
}
