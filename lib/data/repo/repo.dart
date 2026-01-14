import 'package:dartz/dartz.dart';
import 'package:eazifly/core/exceptions/exceptions.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/core/no_return_data_model/no_return_data_entity.dart';
import 'package:eazifly/data/data_source/remote_data_source.dart';
import 'package:eazifly/data/models/auth/chane_password_tojson.dart';
import 'package:eazifly/data/models/auth/change_password_model.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/data/models/auth/login_tojson.dart';
import 'package:eazifly/data/models/auth/show_instructor_profile_model.dart';
import 'package:eazifly/data/models/auth/update_profile_model.dart';
import 'package:eazifly/data/models/auth/update_profile_tojson.dart';
import 'package:eazifly/data/models/balance/post_withdraw_request_to_json.dart';
import 'package:eazifly/data/models/chat_model/check_chat_tojson.dart';
import 'package:eazifly/data/models/chat_model/send_messages_tojson.dart';
import 'package:eazifly/data/models/details/get_request_to_cancel_session_model.dart';
import 'package:eazifly/data/models/details/get_session_details_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/assignments_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/feedbacks_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/quiz_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/report_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/sessions_list_model.dart';
import 'package:eazifly/data/models/get_program_details_model.dart';
import 'package:eazifly/data/models/home/change_session_status/change_session_status_model.dart';
import 'package:eazifly/data/models/home/change_session_status/change_session_status_tojson.dart';
import 'package:eazifly/data/models/home/edit/quizzes/get_home_quizzes.dart';
import 'package:eazifly/data/models/home/get_my_students_model/get_my_students_model.dart';
import 'package:eazifly/data/models/home/get_programs_model/get_programs_model.dart';
import 'package:eazifly/data/models/home/show_user_profile_model/show_user_profile_model.dart';
import 'package:eazifly/data/models/hosts/add_instructor_new_host_tojson.dart';
import 'package:eazifly/data/models/instructor_availability_model.dart';
import 'package:eazifly/data/models/instructor_max_gender_age/update_instructor_max_gender_age_to_json.dart';
import 'package:eazifly/data/models/payment_methods/assign_favourite_payment_method_model.dart';
import 'package:eazifly/data/models/payment_methods/assign_payment_method_model.dart';
import 'package:eazifly/data/models/payment_methods/assign_payment_method_tojson.dart';
import 'package:eazifly/data/models/quiz/assign_user_to_quiz_model.dart';
import 'package:eazifly/data/models/quiz/post_quiz_model.dart';
import 'package:eazifly/data/models/quiz/post_quiz_with_new_question_tojson.dart';
import 'package:eazifly/data/models/quiz/qustion/change_question_status_model.dart';
import 'package:eazifly/data/models/quiz/qustion/get_questions.dart';
import 'package:eazifly/data/models/quiz/qustion/post_qusetion.dart';
import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/correct_user_assignment_tojson.dart';
import 'package:eazifly/data/models/sessions/assignment/store_assignment_tojson.dart';
import 'package:eazifly/data/models/sessions/assignment/update_assignment.dart';
import 'package:eazifly/data/models/sessions/rate_meeting_session/rate_meting_session_to_json.dart';
import 'package:eazifly/data/models/sessions/reports/get_report_questions_model.dart';
import 'package:eazifly/data/models/sessions/reports/post_report_tojson.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/data/models/user/feedback_models/delete_feed_back/delete_feedback.dart';
import 'package:eazifly/data/models/user/feedback_models/post_feedback_model/post_feedback_model.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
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
import 'package:eazifly/domain/entities/assign_users_to_quiz_entities.dart';
import 'package:eazifly/domain/entities/check_chat_entity.dart';
import 'package:eazifly/domain/entities/correct_user_assignment_entities.dart';
import 'package:eazifly/domain/entities/delete_assigned_payment_method_entity.dart';
import 'package:eazifly/domain/entities/destroy_availability_time_entities.dart';
import 'package:eazifly/domain/entities/get_assigned_payment_methods_entity.dart';
import 'package:eazifly/domain/entities/get_assignment_details_entities.dart';
import 'package:eazifly/domain/entities/get_availability_entities.dart';
import 'package:eazifly/domain/entities/get_available_payment_method_entities.dart';
import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
import 'package:eazifly/domain/entities/get_cancelation_requests_entities.dart';
import 'package:eazifly/domain/entities/get_instructor_max_gender_age_entities.dart';
import 'package:eazifly/domain/entities/get_latest_notifications_entities.dart';
import 'package:eazifly/domain/entities/get_meeting_url_entity.dart';
import 'package:eazifly/domain/entities/get_messages_entities.dart';
import 'package:eazifly/domain/entities/get_my_requests_entities.dart';
import 'package:eazifly/domain/entities/get_old_chats_entities.dart';
import 'package:eazifly/domain/entities/get_pending_links_entity.dart';
import 'package:eazifly/domain/entities/get_program_question_entities.dart';
import 'package:eazifly/domain/entities/get_program_users_entities.dart';
import 'package:eazifly/domain/entities/get_quiz_entities.dart';
import 'package:eazifly/domain/entities/get_quiz_users_answers_entities.dart';
import 'package:eazifly/domain/entities/get_session_assignment.dart';
import 'package:eazifly/domain/entities/get_session_content_using_session_id_entity.dart';
import 'package:eazifly/domain/entities/get_user_assignment_entities.dart';
import 'package:eazifly/domain/entities/instructor_availability_time_entities.dart';
import 'package:eazifly/domain/entities/make_feedback_read_entities.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:eazifly/domain/entities/post_quiz_entities.dart';
import 'package:eazifly/domain/entities/post_quiz_with_new_question_entities.dart';
import 'package:eazifly/domain/entities/post_session_assignment_entities.dart';
import 'package:eazifly/domain/entities/post_sessoin_report_entities.dart';
import 'package:eazifly/domain/entities/post_withdraw_request_entities.dart';
import 'package:eazifly/domain/entities/read_notification_entities.dart';
import 'package:eazifly/domain/entities/regenerate_quiz_entities.dart';
import 'package:eazifly/domain/entities/send_messages_entities.dart';
import 'package:eazifly/domain/entities/update_fcm_token_entity.dart';
import 'package:eazifly/domain/entities/update_question_entities.dart';

import '../../core/no_return_data_model/no_return_data_model.dart';
import '../models/games/get_games_categories_model.dart';
import '../models/games/get_games_model.dart';
import '../models/home/change_session_status/change_session_status_to_started_model.dart';
import '../models/hosts/add_instructor_new_host_model.dart';
import '../models/hosts/show_all_hosts_model.dart';
import '../models/sessions/add_meeting_session_content_to_json.dart';
import '../models/sessions/rate_meeting_session/get_rate_options_model.dart';
import '../models/show_report_questions_model.dart';

class Repository extends BaseRepository {
  BaseRemoteDataSource baseRemoteDataSource;

  Repository({required this.baseRemoteDataSource});

  @override
  Future<Either<Failure, LoginModel>> login({required LoginToJson data}) async {
    try {
      final result = await baseRemoteDataSource.login(data: data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GeneralSessionsListModel>> getMySession({
    String? date,
    required int perPage,
    required int currentPage,
  }) async {
    try {
      final result = await baseRemoteDataSource.getMySessions(
        date: date,
        currentPage: currentPage,
        perPage: perPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  // @override
  // Future<Either<Failure, ChangeSessionStatusModel>> changeSessionStatus({
  //   required ChangeSessionStatusToJson data,
  // }) async {
  //   try {
  //     final result = await baseRemoteDataSource.changeSessionStatus(data: data);
  //     return Right(result);
  //   } on ServerException catch (e) {
  //     return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
  //   }
  // }

  @override
  Future<Either<Failure, GetMyStudentsModel>> getMyStudents({
    required int currentPage,
    required int perPage,
    String? name,
    String? phone,
  }) async {
    try {
      final result = await baseRemoteDataSource.getMyStudents(
        currentPage: currentPage,
        perPage: perPage,
        name: name,
        phone: phone,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetProgramsModel>> getPrograms({
    required bool isFilter,
    String? title,
  }) async {
    try {
      final result = await baseRemoteDataSource.getPrograms(
        isFilter: isFilter,
        title: title,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ShowUserProfileModel>> showUserProfile({
    required int userId,
    required int programId,
  }) async {
    final result = await baseRemoteDataSource.showUserProfile(
      userId: userId,
      programId: programId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GeneralFeedbacksListModel>> getUserFeedback({
    required int userId,
  }) async {
    final result = await baseRemoteDataSource.getUserFeedback(userId: userId);
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, PostFeedbackModel>> postFeedback({
    required int userId,
    required String feedback,
  }) async {
    final result = await baseRemoteDataSource.postFeedback(
      userId: userId,
      feedback: feedback,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, DeleteFeedBackModel>> deleteFeedback({
    required int feedBackId,
  }) async {
    final result = await baseRemoteDataSource.deleteFeedback(
      feedbackId: feedBackId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetQuestionsModel>> getQuestions({
    required int questionId,
  }) async {
    final result = await baseRemoteDataSource.getQuestions(
      questionId: questionId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, PostQuestionModel>> postQuestions({
    required QuestionDataToJson data,
  }) async {
    final result = await baseRemoteDataSource.postQuestions(data: data);
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ChangeQuestionStatusModel>> changeQuestionsStatus({
    required int questionId,
    required String status,
  }) async {
    final result = await baseRemoteDataSource.changeQuestionStatus(
      questionId: questionId,
      status: status,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetProgramQuestionEntities>> getProgramQuestions({
    required int programId,
  }) async {
    final result = await baseRemoteDataSource.getProgramQuestions(
      programId: programId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, UpdateQuestionEntities>> updateQuestions({
    required QuestionDataToJson data,
    required int questionId,
  }) async {
    final result = await baseRemoteDataSource.updateQuestions(
      data: data,
      questionId: questionId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, PostQuizDataEntities>> postQuiz({
    required PostQuizDataToJson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.postQuiz(data: data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, RegenerateQuizEntities>> regenerateQuiz({
    required int quizId,
  }) async {
    try {
      final result = await baseRemoteDataSource.regenerateQuiz(quizId: quizId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetUserAssignmentEntities>> getUserAssignment() async {
    try {
      final result = await baseRemoteDataSource.getUserAssignment();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetSessionAssignmentEntities>> getSessionAssignment({
    required int sessionId,
  }) async {
    final result = await baseRemoteDataSource.getSessionAssignemt(
      sessionId: sessionId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetCancelSessionReasonEntities>>
  getCancelSessionReason() async {
    final result = await baseRemoteDataSource.getCancelSessionReason();

    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, CorrectUserAssignmentEntities>> correctUserAssignment({
    required CorrectUserAssignmentTojson data,
    required int assignmentId,
  }) async {
    final result = await baseRemoteDataSource.correctUserAssignemnt(
      assignmentId: assignmentId,
      data: data,
    );

    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, PostSessionAssignmentEntities>> postSessionAssignment({
    required PostSessionAssignmentTojson data,
  }) async {
    final result = await baseRemoteDataSource.postSessionAssignment(data: data);

    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, PostCancelSessionEntities>> postCancelSession({
    required PostCancelSessionToJson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.postCancelSession(data: data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, UpdateSessionAssignmentModel>>
  updateSessionAssignment({
    required PostSessionAssignmentTojson data,
    required int assignmentId,
  }) async {
    final result = await baseRemoteDataSource.updateSessionAssignment(
      data: data,
      assignmentId: assignmentId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GeneralSessionsListModel>> getUserSessions({
    required int userId,
    required int programId,
    required int currentPage,
    required int perPage,
  }) async {
    final result = await baseRemoteDataSource.getUserSessions(
      programId: programId,
      userId: userId,
      perPage: perPage,
      currentPage: currentPage,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetHomeQuizzesModel>> getHomeQuizzes({
    required int currentPage,
    required int perPage,
  }) async {
    final result = await baseRemoteDataSource.getHomeQuizzes(
      currentPage: currentPage,
      perPage: perPage,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetQuizEntities>> getQuiz({
    required int quizId,
  }) async {
    final result = await baseRemoteDataSource.getQuiz(quizId: quizId);
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GeneralSessionsListModel>> getSessionsUsingProgramId({
    required int programId,
    required int currentPage,
    required int perPage,
  }) async {
    try {
      final result = await baseRemoteDataSource.getSessionsUsingProgramId(
        programId: programId,
        currentPage: currentPage,
        perPage: perPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GeneralQuizzesListModel>> getQuizzesUsingProgramId({
    required int programId,
  }) async {
    final result = await baseRemoteDataSource.getQuizzesUsingProgramId(
      programId: programId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GeneralQuizzesListModel>> getUserQuizzes({
    required int programId,
    required int userId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getUserQuizzes(
        programId: programId,
        userId: userId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GeneralAssignmentsListModel>> getStudentAssignment({
    required int programId,
    required int userId,
  }) async {
    final result = await baseRemoteDataSource.getStudentAssignment(
      programId: programId,
      userId: userId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, DestroyAvailabilityTimeEntities>>
  destroyAvailabilityTime({required int timeSlotId}) async {
    final result = await baseRemoteDataSource.destroyAvailabilityTime(
      timeSlotId: timeSlotId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, InstructorAvailabilityEntities>>
  instructorAvailability({required PostAvailabilityTimeDataToJson data}) async {
    final result = await baseRemoteDataSource.instructorAvailabilityTime(
      data: data,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetProgramDetailsModel>> getProgramDetails({
    required int programId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getProgramDetails(
        programId: programId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetMyRequestsEntities>> getMyRequests() async {
    final result = await baseRemoteDataSource.getMyRequests();
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, PostWithdrawRequestEntities>> postWithdrawRequest({
    required PostWithdrawRequestToJson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.postWithdrawRequest(data: data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, MakeFeedbackReadEntities>> makeFeedBackRead({
    required int feedbackId,
  }) async {
    final result = await baseRemoteDataSource.makeFeedBackRead(
      feedbackId: feedbackId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetAvailabilityEntities>> getAvailability() async {
    try {
      final result = await baseRemoteDataSource.getAvailability();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, UpdateFcmTokenEntity>> updateFcmToken({
    required String fcmToken,
  }) async {
    try {
      final result = await baseRemoteDataSource.updateFcmToken(
        fcmToken: fcmToken,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, PostQuizWithNewQuestionEntities>>
  postQuizWithNewQuestion({required PostQuizWithNewQuestionTojson data}) async {
    final result = await baseRemoteDataSource.postQuizWithNewQuestion(
      data: data,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetAssignmentDetailsEntities>> getAssignmentDetails({
    required int assignmentId,
  }) async {
    final result = await baseRemoteDataSource.getAssignmentDetails(
      assignmentId: assignmentId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetLatestNotificationsEntities>>
  getLatestNotification({required String type, required int offset}) async {
    try {
      final result = await baseRemoteDataSource.getLatestNotification(
        type: type,
        offset: offset,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ReadNotificationEntities>> readNotification({
    required int notificationId,
  }) async {
    final result = await baseRemoteDataSource.readNotification(
      notificationId: notificationId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetMessagesEntities>> getMessages({
    required int chatId,
    required int offset,
  }) async {
    final result = await baseRemoteDataSource.getMessages(
      chatId: chatId,
      offset: offset,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, SendMessagesEntities>> sendMessages({
    required SendMessagesTojson data,
  }) async {
    final result = await baseRemoteDataSource.sendMessages(data: data);
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetOldChatsEntities>> getOldChats({
    required String type,
    required String chatType,
  }) async {
    final result = await baseRemoteDataSource.getOldChats(
      type: type,
      chatType: chatType,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetAvailablePaymentMethodsEntity>>
  getAvailablePaymentMethod() async {
    final result = await baseRemoteDataSource.getAvailablePaymentMethod();
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, AssignPaymentMethodModel>> assignPaymentMethod({
    required AssignPaymentMethodTojson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.assignPaymentMethod(data: data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetSessionDetailsModel>> getSessionDetails({
    required int sessionId,
  }) async {
    final result = await baseRemoteDataSource.getSessionDetails(
      sessionId: sessionId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetProgramUsersEntities>> getProgramUsers({
    required int programId,
    required int perPage,
    required int currentPage,
    String? name,
    String? phone,
  }) async {
    final result = await baseRemoteDataSource.getProgramUsers(
      programId: programId,
      currentPage: currentPage,
      perPage: perPage,
      name: name,
      phone: phone,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, AssignUsersToQuizEntities>> assignUsersToQuiz({
    required AssignUsersToQuizToJson data,
  }) async {
    final result = await baseRemoteDataSource.assignUsersToQuiz(data: data);
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ChangePasswordModel>> changePassword({
    required ChangePasswordTojson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.changePassword(data: data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, UpdateProfileModel>> updateProfile({
    required UpdateProfileTojson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.updateProfile(data: data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetRequestToCancelSessionsModel>>
  getRequestToCancelSession() async {
    try {
      final result = await baseRemoteDataSource.getRequestToCancelSession();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GeneralAssignmentsListModel>> getSessionAssignments({
    required int sessionId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getSessionAssignments(
        sessionId: sessionId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetReportQuestionsModel>> getReportQuestions({
    required int perPage,
    required int currentPage,
    required int programId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getReportQuestions(
        currentPage: currentPage,
        perPage: perPage,
        programId: programId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, PostSessionReportEntity>> postSessionReport({
    required ReportDataToJson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.postSessionReport(data: data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GeneralReportsModel>> getSessionReports({
    required int sessionId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getSessionReports(
        sessionId: sessionId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, CheckChatEntity>> checkChat({
    required CheckChatTojson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.checkChat(data: data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GeneralReportsModel>> getUserReports({
    required int userId,
    required int perPage,
    required int currentPage,
  }) async {
    try {
      final result = await baseRemoteDataSource.getUserReports(
        userId: userId,
        currentPage: currentPage,
        perPage: perPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetCancelationRequestsEntity>>
  getCancelationRequests() async {
    final result = await baseRemoteDataSource.getCancelationRequests();
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetQuizUsersAnswersEntity>> getQuizUsersAnswer({
    required int quizId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getQuizUsersAnswer(
        quizId: quizId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetAssignedPaymentMethodsEntity>>
  getAssignedPaymentMethods() async {
    final result = await baseRemoteDataSource.getAssignedPaymentMethods();
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, AssignFavouritePaymentMethodModel>>
  assignFavouritePaymentethod({required int paymentMethodId}) async {
    final result = await baseRemoteDataSource.assignFavouritePaymentethod(
      paymentMethodId: paymentMethodId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, DeleteAssignedPaymentMethodEntity>>
  deleteAssigedPaymentMethod({required int paymentMethodId}) async {
    final result = await baseRemoteDataSource.deleteAssigedPaymentMethod(
      paymentMethodId: paymentMethodId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, AddInstructorNewHostModel>> addInstructorNewHost({
    required AddInstructorNewHostToJson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.addInstructorNewHost(
        data: data,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ShowAllHostsModel>> showAllHosts() async {
    final result = await baseRemoteDataSource.showAllHosts();
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ShowInstructorProfileModel>> showInstructorProfile({
    required int instructorId,
  }) async {
    final result = await baseRemoteDataSource.showInstructorProfile(
      instructorId: instructorId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetSessionContentUsingSessionIdEntity>>
  getSessionContentUsingSessionId({required int sessionId}) async {
    final result = await baseRemoteDataSource.getSessionContentUsingSessionId(
      sessionId: sessionId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, NoReturnDataEntity>>
  addMeetingSessionContentAfterSession({
    required AddMeetingSessionContentAfterSessionToJson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.addSessionContentAfterSession(
        data: data,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ShowReportQuestionsModel>> showReportQuestions({
    required String reportMakerType,
    required String reportForType,
    required int reportMakerId,
    required int reportForId,
    required int meetingSessionId,
  }) async {
    try {
      final result = await baseRemoteDataSource.showReportQuestions(
        meetingSessionId: meetingSessionId,
        reportForId: reportForId,
        reportForType: reportForType,
        reportMakerId: reportMakerId,
        reportMakerType: reportMakerType,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetInstructorMaxGenderAgeEntity>>
  getInstructorMaxGenderAge({required int instructorId}) async {
    try {
      final result = await baseRemoteDataSource.getInstructorMaxGenderAge(
        instructorId: instructorId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetInstructorMaxGenderAgeEntity>>
  updateInstructorMaxGenderAge({
    required UpdateInstructorMaxGenderAgeToJson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.updateInstructorMaxGenderAge(
        data: data,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ChangeSessionStatusModel>> changeSessionStatusToEnded({
    required ChangeSessionStatusToJson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.changeSessionStatusToEnded(
        data: data,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ChangeSessionStatusModel>>
  changeSessionStatusToMissed({required ChangeSessionStatusToJson data}) async {
    try {
      final result = await baseRemoteDataSource.changeSessionStatusToMissed(
        data: data,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ChangeSessionStatusToStartedModel>>
  changeSessionStatusToStarted({
    required ChangeSessionStatusToJson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.changeSessionStatusToStarted(
        data: data,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetGamesModel>> getGames({
    required int programId,
    required int perPage,
    required int currentPage,
  }) async {
    try {
      final result = await baseRemoteDataSource.getGames(
        programId: programId,
        currentPage: currentPage,
        perPage: perPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetMeetingUrlEntity>> getMeetingUrl({
    required int sessionId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getMeetingUrl(
        sessionId: sessionId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetPendingLinksEntity>> getPendingLinks({
    String? status,
    required int currentPage,
    required int perPage,
  }) async {
    try {
      final result = await baseRemoteDataSource.getPendingLinks(
        status: status,
        perPage: perPage,
        currentPage: currentPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetGamesCategoriesModel>> getGamesCategories({
    required int perPage,
    required int currentPage,
  }) async {
    try {
      final result = await baseRemoteDataSource.getGamesCategories(
        perPage: perPage,
        currentPage: currentPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, NoReturnDataModel>> rateMeetingSession({
    required RateMeetingSessionToJson data,
  }) async {
    try {
      final result = await baseRemoteDataSource.rateMeetingSession(data: data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetRateOptionsModel>> getRateOptions() async {
    try {
      final result = await baseRemoteDataSource.getRateOptions();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetAllActivityFoldersEntity>> getAllActivityFolders({
    String? search,
  }) async {
    try {
      final result = await baseRemoteDataSource.getAllAvtivityFolders(
        search: search,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetFolderByIdEntity>> getFolderById({
    required int folderId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getFolderById(
        folderId: folderId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetAllActivitiesEntity>> getAllActivities({
    required int currentPage,
    required int perPage,
  }) async {
    try {
      final result = await baseRemoteDataSource.getAllActivities(
        perPage: perPage,
        currentPage: currentPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetActivityByIdEntity>> getActivityById({
    required int activityId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getActivityById(
        activityId: activityId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetAllWordWallEntity>> getAllWordWall({
    required int currentPage,
    required int perPage,
  }) async {
    try {
      final result = await baseRemoteDataSource.getAllWordWall(
        perPage: perPage,
        currentPage: currentPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetWordWallByIdEntity>> getWordWallById({
    required int wordWallId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getWordWallById(
        wordWallId: wordWallId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetAllFlashCardsEntity>> getAllFlashCard({
    required int currentPage,
    required int perPage,
  }) async {
    try {
      final result = await baseRemoteDataSource.getAllFlashCard(
        perPage: perPage,
        currentPage: currentPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetFlashCardByIdEntity>> getFlashCardById({
    required int flashCardId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getFlashCardById(
        flashCardId: flashCardId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetAllFilesEntity>> getAllFiles({
    required int currentPage,
    required int perPage,
  }) async {
    try {
      final result = await baseRemoteDataSource.getAllFiles(
        perPage: perPage,
        currentPage: currentPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetFileByIdEntity>> getFileById({
    required int fileId,
  }) async {
    try {
      final result = await baseRemoteDataSource.getFileById(fileId: fileId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, SearchActivityAndFoldersEntity>>
  searchActivityAndFolders({required String search}) async {
    try {
      final result = await baseRemoteDataSource.searchActivityAndFolders(
        search: search,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, NoReturnDataEntity>> assignUserToActivity({
    required int activityId,
    required List<int> userIds,
  }) async {
    try {
      final result = await baseRemoteDataSource.assignUserToActivity(
        activityId: activityId,
        userIds: userIds,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }
}
