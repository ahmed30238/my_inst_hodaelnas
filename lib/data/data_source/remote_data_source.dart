import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:eazifly/core/exceptions/exceptions.dart';
import 'package:eazifly/core/network/end_points.dart';
import 'package:eazifly/core/network/error_message_model.dart';
import 'package:eazifly/core/network/networkcall.dart';
import 'package:eazifly/data/models/activities_model/files/get_all_files_model.dart';
import 'package:eazifly/data/models/activities_model/files/get_file_by_id_model.dart';
import 'package:eazifly/data/models/activities_model/flash_cards/get_all_flash_cards_model.dart';
import 'package:eazifly/data/models/activities_model/flash_cards/get_flash_card_by_id_model.dart';
import 'package:eazifly/data/models/activities_model/get_activity_by_id_model.dart';
import 'package:eazifly/data/models/activities_model/get_all_activities_model.dart';
import 'package:eazifly/data/models/activities_model/get_all_activity_folders_model.dart';
import 'package:eazifly/data/models/activities_model/get_folder_by_id_model.dart';
import 'package:eazifly/data/models/activities_model/search/search_activity_and_folders_model.dart';
import 'package:eazifly/data/models/activities_model/word_wall/get_all_word_wall_model.dart';
import 'package:eazifly/data/models/activities_model/word_wall/get_word_wall_by_id_model.dart';
import 'package:eazifly/data/models/auth/chane_password_tojson.dart';
import 'package:eazifly/data/models/auth/change_password_model.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/data/models/auth/login_tojson.dart';
import 'package:eazifly/data/models/auth/show_instructor_profile_model.dart';
import 'package:eazifly/data/models/auth/update_fcm_token_model.dart';
import 'package:eazifly/data/models/auth/update_profile_model.dart';
import 'package:eazifly/data/models/auth/update_profile_tojson.dart';
import 'package:eazifly/data/models/balance/get_my_requests_model.dart';
import 'package:eazifly/data/models/balance/post_withdraw_request_model.dart';
import 'package:eazifly/data/models/balance/post_withdraw_request_to_json.dart';
import 'package:eazifly/data/models/chat_model/check_chat_model.dart';
import 'package:eazifly/data/models/chat_model/check_chat_tojson.dart';
import 'package:eazifly/data/models/chat_model/get_messages_model.dart';
import 'package:eazifly/data/models/chat_model/get_old_chats_model.dart';
import 'package:eazifly/data/models/chat_model/send_messages_model.dart';
import 'package:eazifly/data/models/chat_model/send_messages_tojson.dart';
import 'package:eazifly/data/models/destroy_availibilty_time_model.dart';
import 'package:eazifly/data/models/details/get_cancelation_requests_model.dart';
import 'package:eazifly/data/models/details/get_program_users_model.dart';
import 'package:eazifly/data/models/details/get_request_to_cancel_session_model.dart';
import 'package:eazifly/data/models/details/get_session_details_model.dart';
import 'package:eazifly/data/models/games/get_games_categories_model.dart';
import 'package:eazifly/data/models/games/get_games_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/assignments_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/feedbacks_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/quiz_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/report_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/sessions_list_model.dart';
import 'package:eazifly/data/models/get_availability_model.dart';
import 'package:eazifly/data/models/get_program_details_model.dart';
import 'package:eazifly/data/models/home/change_session_status/change_session_status_model.dart';
import 'package:eazifly/data/models/home/change_session_status/change_session_status_tojson.dart';
import 'package:eazifly/data/models/home/edit/quizzes/get_home_quizzes.dart';
import 'package:eazifly/data/models/home/edit/quizzes/get_quiz_model.dart';
import 'package:eazifly/data/models/home/get_my_students_model/get_my_students_model.dart';
import 'package:eazifly/data/models/home/get_programs_model/get_programs_model.dart';
import 'package:eazifly/data/models/home/show_user_profile_model/show_user_profile_model.dart';
import 'package:eazifly/data/models/hosts/add_instructor_new_host_tojson.dart';
import 'package:eazifly/data/models/hosts/show_all_hosts_model.dart';
import 'package:eazifly/data/models/instructor_availability_model.dart';
import 'package:eazifly/data/models/instructor_max_gender_age/update_instructor_max_gender_age_to_json.dart';
import 'package:eazifly/data/models/notification/get_latest_notification_model.dart';
import 'package:eazifly/data/models/notification/read_notification_model.dart';
import 'package:eazifly/data/models/payment_methods/assign_favourite_payment_method_model.dart';
import 'package:eazifly/data/models/payment_methods/assign_payment_method_model.dart';
import 'package:eazifly/data/models/payment_methods/assign_payment_method_tojson.dart';
import 'package:eazifly/data/models/payment_methods/delete_assigned_payment_method_model.dart';
import 'package:eazifly/data/models/payment_methods/get_assigned_payment_methods_model.dart';
import 'package:eazifly/data/models/payment_methods/get_available_payment_methods_model.dart';
import 'package:eazifly/data/models/quiz/assign_user_to_quiz_model.dart';
import 'package:eazifly/data/models/quiz/get_quiz_users_answers_model.dart';
import 'package:eazifly/data/models/quiz/post_quiz_model.dart';
import 'package:eazifly/data/models/quiz/post_quiz_with_new_question_model.dart';
import 'package:eazifly/data/models/quiz/post_quiz_with_new_question_tojson.dart';
import 'package:eazifly/data/models/quiz/qustion/change_question_status_model.dart';
import 'package:eazifly/data/models/quiz/qustion/get_program_question_model.dart';
import 'package:eazifly/data/models/quiz/qustion/get_questions.dart';
import 'package:eazifly/data/models/quiz/qustion/post_qusetion.dart';
import 'package:eazifly/data/models/quiz/qustion/update_question_model.dart';
import 'package:eazifly/data/models/quiz/regenerate_quiz_model.dart';
import 'package:eazifly/data/models/sessions/add_meeting_session_content_to_json.dart';
import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/correct_user_assignment.dart';
import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/correct_user_assignment_tojson.dart';
import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/get_assignment_details.dart';
import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/get_user_assignment_model.dart';
import 'package:eazifly/data/models/sessions/assignment/show_session_assignment.dart';
import 'package:eazifly/data/models/sessions/assignment/store_assignment.dart';
import 'package:eazifly/data/models/sessions/assignment/store_assignment_tojson.dart';
import 'package:eazifly/data/models/sessions/assignment/update_assignment.dart';
import 'package:eazifly/data/models/sessions/get_cancel_reasons.dart';
import 'package:eazifly/data/models/sessions/get_meeting_url_model.dart';
import 'package:eazifly/data/models/sessions/get_session_content_using_session_id_model.dart';
import 'package:eazifly/data/models/sessions/rate_meeting_session/get_rate_options_model.dart';
import 'package:eazifly/data/models/sessions/rate_meeting_session/rate_meting_session_to_json.dart';
import 'package:eazifly/data/models/sessions/reports/get_report_questions_model.dart';
import 'package:eazifly/data/models/sessions/reports/post_report_tojson.dart';
import 'package:eazifly/data/models/sessions/reports/post_session_report_model.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/data/models/sessions/request_to_cancel_session.dart';
import 'package:eazifly/data/models/user/feedback_models/delete_feed_back/delete_feedback.dart';
import 'package:eazifly/data/models/user/feedback_models/make_feedback_read/make_feedback_read.dart';
import 'package:eazifly/data/models/user/feedback_models/post_feedback_model/post_feedback_model.dart';
import 'package:eazifly/domain/entities/activities/get_activity_by_id_entity.dart';

import '../../core/no_return_data_model/no_return_data_model.dart';
import '../models/get_pending_links_model/get_pending_links_model.dart';
import '../models/home/change_session_status/change_session_status_to_started_model.dart';
import '../models/hosts/add_instructor_new_host_model.dart';
import '../models/instructor_max_gender_age/get_instructor_max_gender_age_model.dart';
import '../models/show_report_questions_model.dart';

abstract class BaseRemoteDataSource {
  Future<LoginModel> login({required LoginToJson data});

  Future<GetPendingLinksModel> getPendingLinks({
    String? status,
    required int perPage,
    required int currentPage,
  });

  Future<GeneralSessionsListModel> getMySessions({
    String? date,
    required int perPage,
    required int currentPage,
  });

  Future<GetMyStudentsModel> getMyStudents({
    required int currentPage,
    required int perPage,
    String? name,
    String? phone,
  });

  Future<GetProgramsModel> getPrograms({required bool isFilter, String? title});

  Future<GetProgramDetailsModel> getProgramDetails({required int programId});

  Future<ShowUserProfileModel> showUserProfile({
    required int userId,
    required int programId,
  });

  Future<GetQuestionsModel> getQuestions({required int questionId});

  Future<GetProgramQuestionsModel> getProgramQuestions({
    required int programId,
  });

  Future<PostQuestionModel> postQuestions({required QuestionDataToJson data});

  Future<UpdateQuestionsModel> updateQuestions({
    required QuestionDataToJson data,
    required int questionId,
  });

  Future<ChangeQuestionStatusModel> changeQuestionStatus({
    required String status,
    required int questionId,
  });

  Future<GeneralFeedbacksListModel> getUserFeedback({required int userId});

  Future<PostFeedbackModel> postFeedback({
    required int userId,
    required String feedback,
  });

  Future<DeleteFeedBackModel> deleteFeedback({required int feedbackId});

  Future<PostQuizDataModel> postQuiz({required PostQuizDataToJson data});

  Future<RegenerateQuizModel> regenerateQuiz({required int quizId});

  Future<GetUserAssignmentModel> getUserAssignment();

  Future<GetCancelSessionReasonModel> getCancelSessionReason();

  Future<GetSessionAssignmentModel> getSessionAssignemt({
    required int sessionId,
  });

  Future<CorrectUserAssignmentModel> correctUserAssignemnt({
    required int assignmentId,
    required CorrectUserAssignmentTojson data,
  });

  Future<PostSessionAssignmentModel> postSessionAssignment({
    required PostSessionAssignmentTojson data,
  });

  Future<UpdateSessionAssignmentModel> updateSessionAssignment({
    required int assignmentId,
    required PostSessionAssignmentTojson data,
  });

  Future<PostCancelSessionModel> postCancelSession({
    required PostCancelSessionToJson data,
  });

  Future<GeneralSessionsListModel> getUserSessions({
    required int programId,
    required int userId,
    required int perPage,
    required int currentPage,
  });

  Future<GetHomeQuizzesModel> getHomeQuizzes({
    required int currentPage,
    required int perPage,
  });

  Future<GeneralSessionsListModel> getSessionsUsingProgramId({
    required int programId,
    required int perPage,
    required int currentPage,
  });

  Future<GeneralQuizzesListModel> getQuizzesUsingProgramId({
    required int programId,
  });

  Future<GetQuizModel> getQuiz({required int quizId});

  Future<GeneralQuizzesListModel> getUserQuizzes({
    required int programId,
    required int userId,
  });

  Future<GeneralAssignmentsListModel> getStudentAssignment({
    required int programId,
    required int userId,
  });

  Future<DestroyAvailabilityTimeModel> destroyAvailabilityTime({
    required int timeSlotId,
  });

  Future<InstructorAvailabilityModel> instructorAvailabilityTime({
    required PostAvailabilityTimeDataToJson data,
  });

  Future<GetMyRequestsModel> getMyRequests();

  Future<NoReturnDataModel> rateMeetingSession({
    required RateMeetingSessionToJson data,
  });

  Future<PostWithdrawRequestModel> postWithdrawRequest({
    required PostWithdrawRequestToJson data,
  });

  Future<MakeFeedbackReadModel> makeFeedBackRead({required int feedbackId});

  // Future<ChangeSessionStatusModel> changeSessionStatus({
  //   required ChangeSessionStatusToJson data,
  // });

  Future<ChangeSessionStatusToStartedModel> changeSessionStatusToStarted({
    required ChangeSessionStatusToJson data,
  });

  Future<ChangeSessionStatusModel> changeSessionStatusToEnded({
    required ChangeSessionStatusToJson data,
  });

  Future<ChangeSessionStatusModel> changeSessionStatusToMissed({
    required ChangeSessionStatusToJson data,
  });

  Future<GetAvailabilityModel> getAvailability();

  Future<GetRateOptionsModel> getRateOptions();

  Future<AssignPaymentMethodModel> assignPaymentMethod({
    required AssignPaymentMethodTojson data,
  });

  Future<UpdateFcmTokenModel> updateFcmToken({required String fcmToken});

  Future<CreateQuizWithNewQuestionModel> postQuizWithNewQuestion({
    required PostQuizWithNewQuestionTojson data,
  });

  Future<GetAssignmentDetailsModel> getAssignmentDetails({
    required int assignmentId,
  });

  Future<GetLatestNotificationModel> getLatestNotification({
    required int offset,
    required String type,
  });

  Future<GetInstructorPaymentMethodModel> getAvailablePaymentMethod();

  Future<GetAssignedPaymentMethodsModel> getAssignedPaymentMethods();

  Future<ReadNotificationModel> readNotification({required int notificationId});

  Future<GetMessagesModel> getMessages({
    required int chatId,
    required int offset,
  });

  Future<GetProgramUsersModel> getProgramUsers({
    required int programId,
    required int perPage,
    required int currentPage,
    String? name,
    String? phone,
  });

  Future<AssignUserToQuizModel> assignUsersToQuiz({
    required AssignUsersToQuizToJson data,
  });

  Future<GetSessionDetailsModel> getSessionDetails({required int sessionId});

  Future<SendMessagesModel> sendMessages({required SendMessagesTojson data});

  Future<GetOldChatsModel> getOldChats({
    required String type,
    required String chatType,
  });

  Future<ChangePasswordModel> changePassword({
    required ChangePasswordTojson data,
  });

  Future<UpdateProfileModel> updateProfile({required UpdateProfileTojson data});

  Future<GetRequestToCancelSessionsModel> getRequestToCancelSession();

  Future<GeneralAssignmentsListModel> getSessionAssignments({
    required int sessionId,
  });

  Future<GetReportQuestionsModel> getReportQuestions({
    required int perPage,
    required int currentPage,
    required int programId,
  });

  Future<GetMeetingUrlModel> getMeetingUrl({required int sessionId});

  Future<PostSessionReportModel> postSessionReport({
    required ReportDataToJson data,
  });

  Future<GeneralReportsModel> getSessionReports({required int sessionId});

  Future<GeneralReportsModel> getUserReports({
    required int userId,
    required int perPage,
    required int currentPage,
  });

  Future<CheckChatModel> checkChat({required CheckChatTojson data});

  Future<GetCancelationRequestsModel> getCancelationRequests();

  Future<GetQuizUsersAnswersModel> getQuizUsersAnswer({required int quizId});

  Future<AssignFavouritePaymentMethodModel> assignFavouritePaymentethod({
    required int paymentMethodId,
  });

  Future<DeleteAssignedPaymentMethodModel> deleteAssigedPaymentMethod({
    required int paymentMethodId,
  });

  Future<ShowAllHostsModel> showAllHosts();

  Future<GetInstructorMaxGenderAgeModel> getInstructorMaxGenderAge({
    required int instructorId,
  });

  Future<GetInstructorMaxGenderAgeModel> updateInstructorMaxGenderAge({
    required UpdateInstructorMaxGenderAgeToJson data,
  });

  Future<ShowInstructorProfileModel> showInstructorProfile({
    required int instructorId,
  });

  Future<AddInstructorNewHostModel> addInstructorNewHost({
    required AddInstructorNewHostToJson data,
  });

  Future<GetSessionContentUsingSessionIdModel> getSessionContentUsingSessionId({
    required int sessionId,
  });

  Future<NoReturnDataModel> addSessionContentAfterSession({
    required AddMeetingSessionContentAfterSessionToJson data,
  });

  Future<ShowReportQuestionsModel> showReportQuestions({
    required String reportMakerType,
    required String reportForType,
    required int reportMakerId,
    required int reportForId,
    required int meetingSessionId,
  });

  Future<GetGamesModel> getGames({
    required int perPage,
    required int currentPage,
    required int programId,
  });

  Future<GetGamesCategoriesModel> getGamesCategories({
    required int perPage,
    required int currentPage,
  });

  /// ACTIVITIES
  Future<GetAllActivityFoldersModel> getAllAvtivityFolders({String? search});
  Future<GetFolderByIdModel> getFolderById({required int folderId});
  Future<GetAllActivitiesModel> getAllActivities({
    required int perPage,
    required int currentPage,
  });
  Future<GetActivityByIdEntity> getActivityById({required int activityId});
  Future<GetAllWordWallModel> getAllWordWall({
    required int perPage,
    required int currentPage,
  });
  Future<GetWordWallByIdModel> getWordWallById({required int wordWallId});
  Future<GetAllFlashCardsModel> getAllFlashCard({
    required int perPage,
    required int currentPage,
  });
  Future<GetFlashCardByIdModel> getFlashCardById({required int flashCardId});
  Future<GetAllFilesModel> getAllFiles({
    required int perPage,
    required int currentPage,
  });
  Future<GetFileByIdModel> getFileById({required int fileId});
  Future<SearchActivityAndFoldersModel> searchActivityAndFolders({
    required String search,
  });
  Future<NoReturnDataModel> assignUserToActivity({
    required int activityId,
    required List<int> userIds,
  });
}

class RemoteDataSource extends BaseRemoteDataSource {
  @override
  Future<LoginModel> login({required LoginToJson data}) async {
    var response = await NetworkCall().post(
      path: EndPoints.login,
      data: FormData.fromMap(data.toJson()),
    );
    log("$response ${data.loginCredential?.value} ${data.password}");
    if (response?.statusCode == 200) {
      return LoginModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  // @override
  // Future<ChangeSessionStatusModel> changeSessionStatus({
  //   required ChangeSessionStatusToJson data,
  // }) async {
  //   var response = await NetworkCall().post(
  //     path: EndPoints.changeSessionStatus,
  //     data: data.toJson(),
  //   );
  //   if (response?.statusCode == 200) {
  //     return ChangeSessionStatusModel.fromJson(response?.data);
  //   } else {
  //     throw ServerException(
  //       errorMessageModel: ErrorMessageModel.fromjson(response?.data),
  //     );
  //   }
  // }

  @override
  Future<GeneralSessionsListModel> getMySessions({
    String? date,
    required int perPage,
    required int currentPage,
  }) async {
    final response = await NetworkCall().get(
      path: EndPoints.getMySessionsEndPoints(
        currentPage: currentPage,
        perPage: perPage,
        date: date,
      ),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GeneralSessionsListModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetMyStudentsModel> getMyStudents({
    required int currentPage,
    required int perPage,
    String? name,
    String? phone,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getMyStudentsEndPoints(
        currentPage: currentPage,
        perPage: perPage,
        name: name,
        phone: phone,
      ),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetMyStudentsModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetProgramsModel> getPrograms({
    required bool isFilter,
    String? title,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getMyProgramsEndPoints(isFilter: isFilter, title: title),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetProgramsModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<ShowUserProfileModel> showUserProfile({
    required int userId,
    required int programId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getUserProfileEndPoints(
        userId: userId,
        programId: programId,
      ),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return ShowUserProfileModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GeneralFeedbacksListModel> getUserFeedback({
    required int userId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getUserFeedback(id: userId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GeneralFeedbacksListModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<PostFeedbackModel> postFeedback({
    required int userId,
    required String feedback,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.postFeedBack,
      data: FormData.fromMap({"user_id": userId, "feedback": feedback}),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return PostFeedbackModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<DeleteFeedBackModel> deleteFeedback({required int feedbackId}) async {
    var response = await NetworkCall().post(
      path: EndPoints.deleteFeedback(id: feedbackId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return DeleteFeedBackModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetQuestionsModel> getQuestions({required int questionId}) async {
    var response = await NetworkCall().get(
      path: EndPoints.getquestions(id: questionId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetQuestionsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<PostQuestionModel> postQuestions({
    required QuestionDataToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.postQuestion,
      data: FormData.fromMap(data.toJson()),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return PostQuestionModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<ChangeQuestionStatusModel> changeQuestionStatus({
    required String status,
    required int questionId,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.changeQuestionStatus,
      data: FormData.fromMap({"status": status, "question_id": questionId}),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return ChangeQuestionStatusModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetProgramQuestionsModel> getProgramQuestions({
    required int programId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getProgramQuestionsEndPoint(programId: programId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetProgramQuestionsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<UpdateQuestionsModel> updateQuestions({
    required QuestionDataToJson data,
    required int questionId,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.updateQuestion(questionId: questionId),
      data: FormData.fromMap(data.toJson()),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return UpdateQuestionsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<PostQuizDataModel> postQuiz({required PostQuizDataToJson data}) async {
    var response = await NetworkCall().post(
      path: EndPoints.postQuiz,
      data: FormData.fromMap(data.toJson()),
    );

    if (response?.statusCode == 200 && response?.data['data'] != null) {
      log("${response?.data}");
      return PostQuizDataModel.fromJson(
        response?.data['data'],
      ); // ✅ فقط البيانات مش الرسالة كلها
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<RegenerateQuizModel> regenerateQuiz({required int quizId}) async {
    var response = await NetworkCall().post(
      path: EndPoints.regenerateQuiz(quizId: quizId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return RegenerateQuizModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetUserAssignmentModel> getUserAssignment() async {
    var response = await NetworkCall().get(path: EndPoints.getUserAssignment);
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetUserAssignmentModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetSessionAssignmentModel> getSessionAssignemt({
    required int sessionId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getSessionAssignment(sessionId: sessionId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetSessionAssignmentModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetCancelSessionReasonModel> getCancelSessionReason() async {
    var response = await NetworkCall().get(
      path: EndPoints.getCancelSessionReason,
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetCancelSessionReasonModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<CorrectUserAssignmentModel> correctUserAssignemnt({
    required int assignmentId,
    required CorrectUserAssignmentTojson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.correctUserAssignment(assignmentId: assignmentId),
      data: FormData.fromMap(data.toJson()),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return CorrectUserAssignmentModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<PostSessionAssignmentModel> postSessionAssignment({
    required PostSessionAssignmentTojson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.postSessionAssignment,
      data: FormData.fromMap(data.tojson()),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return PostSessionAssignmentModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<PostCancelSessionModel> postCancelSession({
    required PostCancelSessionToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.postCancelSession,
      data: FormData.fromMap(data.toJson()),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return PostCancelSessionModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<UpdateSessionAssignmentModel> updateSessionAssignment({
    required int assignmentId,
    required PostSessionAssignmentTojson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.updateSessionAssignment(assignmentId: assignmentId),
      data: FormData.fromMap(data.tojson()),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return UpdateSessionAssignmentModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GeneralSessionsListModel> getUserSessions({
    required int programId,
    required int userId,
    required int perPage,
    required int currentPage,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getUserSession(
        programId: programId,
        userId: userId,
        perPage: perPage,
        currentPage: currentPage,
      ),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GeneralSessionsListModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetHomeQuizzesModel> getHomeQuizzes({
    required int currentPage,
    required int perPage,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getHomeQuizzes(
        currentPage: currentPage,
        perPage: perPage,
      ),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetHomeQuizzesModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetQuizModel> getQuiz({required int quizId}) async {
    var response = await NetworkCall().get(
      path: EndPoints.getQuiz(quizId: quizId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetQuizModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GeneralSessionsListModel> getSessionsUsingProgramId({
    required int programId,
    required int perPage,
    required int currentPage,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getSessionUsingProgramId(
        programId: programId,
        currentPage: currentPage,
        perPage: perPage,
      ),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GeneralSessionsListModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GeneralQuizzesListModel> getQuizzesUsingProgramId({
    required int programId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getProgramQuizUsingProgramId(programId: programId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GeneralQuizzesListModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GeneralQuizzesListModel> getUserQuizzes({
    required int programId,
    required int userId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getUserQuizzes(userId: userId, programId: programId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GeneralQuizzesListModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GeneralAssignmentsListModel> getStudentAssignment({
    required int programId,
    required int userId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getStudentAssignment(
        userId: userId,
        programId: programId,
      ),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GeneralAssignmentsListModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<DestroyAvailabilityTimeModel> destroyAvailabilityTime({
    required int timeSlotId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.destroyAvailabilityTime(timeSlotId: timeSlotId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return DestroyAvailabilityTimeModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<InstructorAvailabilityModel> instructorAvailabilityTime({
    required PostAvailabilityTimeDataToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.instructorAvailability,
      data: FormData.fromMap(data.toJson()),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return InstructorAvailabilityModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetProgramDetailsModel> getProgramDetails({
    required int programId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getProgramDetails(programId: programId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetProgramDetailsModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetMyRequestsModel> getMyRequests() async {
    var response = await NetworkCall().get(path: EndPoints.getMyRequests);
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetMyRequestsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<PostWithdrawRequestModel> postWithdrawRequest({
    required PostWithdrawRequestToJson data,
  }) async {
    var response = await NetworkCall().post(
      data: FormData.fromMap(data.toJson()),
      path: EndPoints.postWithdrawRequest,
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return PostWithdrawRequestModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<MakeFeedbackReadModel> makeFeedBackRead({
    required int feedbackId,
  }) async {
    var response = await NetworkCall().post(
      data: FormData.fromMap({"feedback_id": feedbackId}),
      path: EndPoints.makeFeedbackRead,
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return MakeFeedbackReadModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetAvailabilityModel> getAvailability() async {
    var response = await NetworkCall().get(path: EndPoints.getAvailability);
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetAvailabilityModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<UpdateFcmTokenModel> updateFcmToken({required String fcmToken}) async {
    var response = await NetworkCall().post(
      data: FormData.fromMap({"fcm_token": fcmToken}),
      path: EndPoints.updateFcmToken,
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return UpdateFcmTokenModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<CreateQuizWithNewQuestionModel> postQuizWithNewQuestion({
    required PostQuizWithNewQuestionTojson data,
  }) async {
    var response = await NetworkCall().post(
      data: FormData.fromMap(data.toJson()),
      path: EndPoints.postQuizWithNewQuestions,
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return CreateQuizWithNewQuestionModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetAssignmentDetailsModel> getAssignmentDetails({
    required int assignmentId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getAssignmentDetails(assignmentId: assignmentId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetAssignmentDetailsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetLatestNotificationModel> getLatestNotification({
    required int offset,
    required String type,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getLatestNotification(type: type, offset: offset),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetLatestNotificationModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<ReadNotificationModel> readNotification({
    required int notificationId,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.readNotification(notificationID: notificationId),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return ReadNotificationModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetMessagesModel> getMessages({
    required int chatId,
    required int offset,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getMessages(chatId: chatId, offset: offset),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetMessagesModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<SendMessagesModel> sendMessages({
    required SendMessagesTojson data,
  }) async {
    FormData formData = FormData();
    formData.fields.addAll([
      MapEntry("message", data.message ?? ""),
      MapEntry("receiver_id", data.receiverId ?? ""),
      MapEntry("receiver_type", data.receiverType ?? ""),
      MapEntry("sender_id", data.senderId),
      MapEntry("sender_type", data.senderType),
      MapEntry("type", data.type ?? ""),
      MapEntry("chat_id", data.chatId ?? ""),
    ]);
    if (data.file != null) {
      if (data.file!.isNotEmpty) {
        final File fileFile = File(data.file ?? "");
        if (await fileFile.exists()) {
          formData.files.add(
            MapEntry(
              "file",
              await MultipartFile.fromFile(
                data.file ?? "",
                filename: data.file?.split('/').last,
              ),
            ),
          );
          log('file added to FormData: ${data.file?.split('/').last}');
        } else {
          throw Exception('file file does not exist at path: ${data.file}');
        }
      }
    }
    log('FormData fields: ${formData.fields.length}');
    log('FormData files: ${formData.files.length}');
    var response = await NetworkCall().post(
      data: formData,
      path: EndPoints.sendMessages,
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return SendMessagesModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetOldChatsModel> getOldChats({
    required String type,
    required String chatType,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getOldChats(type: type, chatType: chatType),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetOldChatsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetInstructorPaymentMethodModel> getAvailablePaymentMethod() async {
    var response = await NetworkCall().get(
      path: EndPoints.getAvailablePaymentMethod,
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetInstructorPaymentMethodModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<AssignPaymentMethodModel> assignPaymentMethod({
    required AssignPaymentMethodTojson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.assignPaymentMethod,
      data: FormData.fromMap(data.toJson()),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return AssignPaymentMethodModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetSessionDetailsModel> getSessionDetails({
    required int sessionId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getSessionDetails(sessionId: sessionId),
    );
    if (response?.statusCode == 200) {
      log("yyy ${response?.data}");
      return GetSessionDetailsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetProgramUsersModel> getProgramUsers({
    required int programId,
    required int perPage,
    required int currentPage,
    String? name,
    String? phone,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getProgramUsers(
        programId: programId,
        perPage: perPage,
        currentPage: currentPage,
        name: name,
        phone: phone,
      ),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetProgramUsersModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<AssignUserToQuizModel> assignUsersToQuiz({
    required AssignUsersToQuizToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.assignUsersToQuiz,
      data: data.toJson(), // إرسال JSON مباشرة بدون FormData
    );

    if (response?.statusCode == 200) {
      log("Response Data: ${response?.data}");
      log("Sent JSON: ${jsonEncode(data.toJson())}");

      return AssignUserToQuizModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<ChangePasswordModel> changePassword({
    required ChangePasswordTojson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.changePassword,
      data: FormData.fromMap(data.toJson()), // إرسال JSON مباشرة بدون FormData
    );

    if (response?.statusCode == 200) {
      return ChangePasswordModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<UpdateProfileModel> updateProfile({
    required UpdateProfileTojson data,
  }) async {
    try {
      FormData formData = FormData();

      // إضافة جميع الحقول النصية
      formData.fields.addAll([
        MapEntry("age", data.age),
        MapEntry("whats_app", data.whatsApp),
        MapEntry("address", data.address),
        MapEntry("email", data.email),
        MapEntry("phone", data.phone),
        MapEntry("reason", data.reason),
        MapEntry("name_en", data.nameEn),
        MapEntry("name_ar", data.nameAr),
      ]);

      // إضافة الصورة إذا كانت موجودة
      if (data.image != null && data.image!.isNotEmpty) {
        final File imageFile = File(data.image!);
        if (await imageFile.exists()) {
          formData.files.add(
            MapEntry(
              "image",
              await MultipartFile.fromFile(
                data.image!,
                filename: data.image!.split('/').last,
              ),
            ),
          );
          log(
            'Profile image added to FormData: ${data.image!.split('/').last}',
          );
        } else {
          throw Exception(
            'Profile image file does not exist at path: ${data.image}',
          );
        }
      }

      log('UpdateProfile FormData fields: ${formData.fields.length}');
      log('UpdateProfile FormData files: ${formData.files.length}');

      var response = await NetworkCall().post(
        path: EndPoints.updateProfile,
        data: formData,
        isMultipart: true,
      );

      if (response?.statusCode == 200) {
        return UpdateProfileModel.fromJson(response?.data);
      } else {
        log('UpdateProfile Error response: ${response?.data}');
        throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(response?.data),
        );
      }
    } catch (e) {
      log('Error in updateProfile remote: $e');
      rethrow;
    }
  }

  @override
  Future<GetRequestToCancelSessionsModel> getRequestToCancelSession() async {
    var response = await NetworkCall().get(
      path: EndPoints.getRequestToCancelSession,
    );

    if (response?.statusCode == 200) {
      return GetRequestToCancelSessionsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GeneralAssignmentsListModel> getSessionAssignments({
    required int sessionId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getSessionAssignments(sessionId: sessionId),
    );

    if (response?.statusCode == 200) {
      return GeneralAssignmentsListModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetReportQuestionsModel> getReportQuestions({
    required int perPage,
    required int currentPage,
    required int programId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getReportQuestions(
        perPage: perPage,
        currentPage: currentPage,
        programId: programId,
      ),
    );

    if (response?.statusCode == 200) {
      return GetReportQuestionsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<PostSessionReportModel> postSessionReport({
    required ReportDataToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.postSessionReport,
      data: data.toJson(),
    );

    if (response?.statusCode == 200) {
      return PostSessionReportModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GeneralReportsModel> getSessionReports({
    required int sessionId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getSessionReports(sessionId: sessionId),
    );

    if (response?.statusCode == 200) {
      return GeneralReportsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<CheckChatModel> checkChat({required CheckChatTojson data}) async {
    var response = await NetworkCall().post(
      path: EndPoints.checkChat,
      data: data.toJson(),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return CheckChatModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GeneralReportsModel> getUserReports({
    required int userId,
    required int perPage,
    required int currentPage,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getUserReports(
        userId: userId,
        perPage: perPage,
        currentPage: currentPage,
      ),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GeneralReportsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetCancelationRequestsModel> getCancelationRequests() async {
    var response = await NetworkCall().get(
      path: EndPoints.getRequestToCancelSession,
    );
    if (response?.statusCode == 200) {
      return GetCancelationRequestsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetQuizUsersAnswersModel> getQuizUsersAnswer({
    required int quizId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getQuizUsersAnswer(quizId: quizId),
    );

    if (response?.statusCode == 200) {
      return GetQuizUsersAnswersModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetAssignedPaymentMethodsModel> getAssignedPaymentMethods() async {
    var response = await NetworkCall().get(
      path: EndPoints.getAssignedPaymentMethod,
    );

    if (response?.statusCode == 200) {
      return GetAssignedPaymentMethodsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<AssignFavouritePaymentMethodModel> assignFavouritePaymentethod({
    required int paymentMethodId,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.assignFavouritePaymentMethod(
        paymentMethodId: paymentMethodId,
      ),
    );

    if (response?.statusCode == 200) {
      return AssignFavouritePaymentMethodModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<DeleteAssignedPaymentMethodModel> deleteAssigedPaymentMethod({
    required int paymentMethodId,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.deleteAssignedPaymentMethod(
        paymentMethodId: paymentMethodId,
      ),
    );

    if (response?.statusCode == 200) {
      return DeleteAssignedPaymentMethodModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<AddInstructorNewHostModel> addInstructorNewHost({
    required AddInstructorNewHostToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.addInstructorNewHosts,
      data: data.toJson(),
    );

    if (response?.statusCode == 200) {
      return AddInstructorNewHostModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<ShowAllHostsModel> showAllHosts() async {
    var response = await NetworkCall().get(path: EndPoints.showAllHosts);

    if (response?.statusCode == 200) {
      return ShowAllHostsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<ShowInstructorProfileModel> showInstructorProfile({
    required int instructorId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.showInstructorProfile(instructorId: instructorId),
    );

    if (response?.statusCode == 200) {
      return ShowInstructorProfileModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetSessionContentUsingSessionIdModel> getSessionContentUsingSessionId({
    required int sessionId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getSessionContentUsingSessionId(sessionId: sessionId),
    );

    if (response?.statusCode == 200) {
      return GetSessionContentUsingSessionIdModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<NoReturnDataModel> addSessionContentAfterSession({
    required AddMeetingSessionContentAfterSessionToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.addMeetingSessionContentAfterSession,
      data: FormData.fromMap(data.toJson()),
    );

    if (response?.statusCode == 200) {
      return NoReturnDataModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<ShowReportQuestionsModel> showReportQuestions({
    required String reportMakerType,
    required String reportForType,
    required int reportMakerId,
    required int reportForId,
    required int meetingSessionId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.showReportQuestions(
        meetingSessionId: meetingSessionId,
        reportForId: reportForId,
        reportForType: reportForType,
        reportMakerId: reportMakerId,
        reportMakerType: reportMakerType,
      ),
    );
    if (response?.statusCode == 200) {
      log("${response?.data}");
      return ShowReportQuestionsModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetInstructorMaxGenderAgeModel> getInstructorMaxGenderAge({
    required int instructorId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getInstructorMaxGenderAge(instructorId: instructorId),
    );

    if (response?.statusCode == 200) {
      return GetInstructorMaxGenderAgeModel.fromJson(response?.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response?.data),
      );
    }
  }

  @override
  Future<GetInstructorMaxGenderAgeModel> updateInstructorMaxGenderAge({
    required UpdateInstructorMaxGenderAgeToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.updateInstructorMaxGenderAge,
      data: data.toJson(),
    );

    if (response?.statusCode == 200) {
      return GetInstructorMaxGenderAgeModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<ChangeSessionStatusModel> changeSessionStatusToEnded({
    required ChangeSessionStatusToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.changeSessionStatusToEnded,
      data: data.toJson(),
    );

    if (response?.statusCode == 200) {
      return ChangeSessionStatusModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<ChangeSessionStatusModel> changeSessionStatusToMissed({
    required ChangeSessionStatusToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.changeSessionStatusToMissed,
      data: data.toJson(),
    );

    if (response?.statusCode == 200) {
      return ChangeSessionStatusModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<ChangeSessionStatusToStartedModel> changeSessionStatusToStarted({
    required ChangeSessionStatusToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.changeSessionStatusToStarted,
      data: data.toJson(),
    );

    if (response?.statusCode == 200) {
      return ChangeSessionStatusToStartedModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetGamesModel> getGames({
    required int perPage,
    required int currentPage,
    required int programId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getGames(
        perPage: perPage,
        currentPage: currentPage,
        programId: programId,
      ),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetGamesModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetMeetingUrlModel> getMeetingUrl({required int sessionId}) async {
    var response = await NetworkCall().get(
      path: EndPoints.getMeetingUrl(sessionId: sessionId),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetMeetingUrlModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetPendingLinksModel> getPendingLinks({
    String? status,
    required int currentPage,
    required int perPage,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getPendingLinks(
        status: status,
        perPage: perPage,
        currentPage: currentPage,
      ),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetPendingLinksModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetGamesCategoriesModel> getGamesCategories({
    required int perPage,
    required int currentPage,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getGamesCategories(
        perPage: perPage,
        currentPage: currentPage,
      ),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetGamesCategoriesModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<NoReturnDataModel> rateMeetingSession({
    required RateMeetingSessionToJson data,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.rateMeetingSession,
      data: data.toJson(),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return NoReturnDataModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetRateOptionsModel> getRateOptions() async {
    var response = await NetworkCall().get(path: EndPoints.rateOptions);

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetRateOptionsModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetAllActivityFoldersModel> getAllAvtivityFolders({
    String? search,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getAllActivityFolders(search: search),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetAllActivityFoldersModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetFolderByIdModel> getFolderById({required int folderId}) async {
    var response = await NetworkCall().get(
      path: EndPoints.getFolderById(folderId: folderId),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetFolderByIdModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetAllActivitiesModel> getAllActivities({
    required int perPage,
    required int currentPage,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getAllActivities(
        perPage: perPage,
        currentPage: currentPage,
      ),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetAllActivitiesModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetActivityByIdModel> getActivityById({
    required int activityId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getActivityById(activityId: activityId),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetActivityByIdModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetAllWordWallModel> getAllWordWall({
    required int perPage,
    required int currentPage,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getAllWordWall(
        currentPage: currentPage,
        perPage: perPage,
      ),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetAllWordWallModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetWordWallByIdModel> getWordWallById({
    required int wordWallId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getWordWallById(wordWallId: wordWallId),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetWordWallByIdModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetAllFlashCardsModel> getAllFlashCard({
    required int perPage,
    required int currentPage,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getAllFlashCards(
        currentPage: currentPage,
        perPage: perPage,
      ),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetAllFlashCardsModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetFlashCardByIdModel> getFlashCardById({
    required int flashCardId,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getFlashCardById(flashCardId: flashCardId),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetFlashCardByIdModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetAllFilesModel> getAllFiles({
    required int perPage,
    required int currentPage,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.getAllFiles(perPage: perPage, currentPage: currentPage),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetAllFilesModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<GetFileByIdModel> getFileById({required int fileId}) async {
    var response = await NetworkCall().get(
      path: EndPoints.getFileById(fileId: fileId),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return GetFileByIdModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<SearchActivityAndFoldersModel> searchActivityAndFolders({
    required String search,
  }) async {
    var response = await NetworkCall().get(
      path: EndPoints.searchActivityAndFolders(search: search),
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return SearchActivityAndFoldersModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }

  @override
  Future<NoReturnDataModel> assignUserToActivity({
    required int activityId,
    required List<int> userIds,
  }) async {
    var response = await NetworkCall().post(
      path: EndPoints.assignUserToActivity,
      data: {
        "activity_id": activityId,
        "user_ids": userIds,
      },
    );

    if (response?.statusCode == 200) {
      log("${response?.data}");
      return NoReturnDataModel.fromJson(response?.data);
    } else if (response?.statusCode == 422) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: _extractErrorMessage(response?.data['message']),
        ),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusMessage: "حدث خطأ غير متوقع",
        ),
      );
    }
  }
}

String _extractErrorMessage(dynamic message) {
  if (message == null) return "حدث خطأ غير متوقع";

  if (message is String) return message;

  if (message is Map<String, dynamic>) {
    for (var value in message.values) {
      if (value is List && value.isNotEmpty) {
        return value.first.toString();
      } else if (value is String) {
        return value;
      }
    }
  }

  return "حدث خطأ غير متوقع";
}
