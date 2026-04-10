import "package:dio/dio.dart";
import "package:eazifly/core/general_failure/crashlytics_services.dart";
import "package:eazifly/data/data_source/remote_data_source.dart";
import "package:eazifly/data/repo/repo.dart";
import "package:eazifly/domain/base_repo/repo.dart";
import "package:eazifly/domain/use_cases/activities/assign_user_to_activity.dart";
import "package:eazifly/domain/use_cases/activities/flashcards/get_all_flashcads_usecase.dart";
import "package:eazifly/domain/use_cases/activities/flashcards/get_flashcard_by_id_usecase.dart";
import "package:eazifly/domain/use_cases/activities/get_activity_by_id_usecase.dart";
import "package:eazifly/domain/use_cases/activities/get_all_activities_usecase.dart";
import "package:eazifly/domain/use_cases/activities/get_all_activity_folders_usecase.dart";
import "package:eazifly/domain/use_cases/activities/get_folder_by_id_usecase.dart";
import "package:eazifly/domain/use_cases/activities/search/search_activity_and_folders_usecase.dart";
import "package:eazifly/domain/use_cases/activities/word_wall/get_all_word_wall_usecase.dart";
import "package:eazifly/domain/use_cases/activities/word_wall/get_word_wall_by_id_usecase.dart";
import "package:eazifly/domain/use_cases/add_instructor_new_host_usecase.dart";
import "package:eazifly/domain/use_cases/assign_favourite_payment_method_usecase.dart";
import "package:eazifly/domain/use_cases/assign_payment_method_usecase.dart";
import "package:eazifly/domain/use_cases/assign_users_to_quiz_usecase.dart";
import "package:eazifly/domain/use_cases/change_password_usecase.dart";
import "package:eazifly/domain/use_cases/change_question_status_usecase.dart";
import "package:eazifly/domain/use_cases/change_session_status_to_started.dart";
import "package:eazifly/domain/use_cases/check_chat_usecase.dart";
import "package:eazifly/domain/use_cases/delete_assigned_payment_method_usecase.dart";
import "package:eazifly/domain/use_cases/destroy_availability_time_usecase.dart";
import "package:eazifly/domain/use_cases/get_assigned_payment_method_usecase.dart";
import "package:eazifly/domain/use_cases/get_assignment_details_usecase.dart";
import "package:eazifly/domain/use_cases/get_available_payment_method_usecase.dart";
import "package:eazifly/domain/use_cases/get_avalability_usecase.dart";
import "package:eazifly/domain/use_cases/get_cancel_session_reason_usecase.dart";
import "package:eazifly/domain/use_cases/get_cancelation_requests_usecase.dart";
import "package:eazifly/domain/use_cases/get_home_quizzes_usecase.dart";
import "package:eazifly/domain/use_cases/get_latest_notification_usecase.dart";
import "package:eazifly/domain/use_cases/get_messages_usecase.dart";
import "package:eazifly/domain/use_cases/get_my_requests_usecase.dart";
import "package:eazifly/domain/use_cases/get_my_sessions_usecase.dart";
import "package:eazifly/domain/use_cases/get_my_students.dart";
import "package:eazifly/domain/use_cases/get_old_chats_usecase.dart";
import "package:eazifly/domain/use_cases/get_pending_links_use_case.dart";
import "package:eazifly/domain/use_cases/get_program_details_usecase.dart";
import "package:eazifly/domain/use_cases/get_program_question_usecase.dart";
import "package:eazifly/domain/use_cases/get_program_quizzes_using_program_id_usecase.dart";
import "package:eazifly/domain/use_cases/get_program_users_usecase.dart";
import "package:eazifly/domain/use_cases/get_programs.dart";
import "package:eazifly/domain/use_cases/get_question_usecase.dart";
import "package:eazifly/domain/use_cases/get_quiz_usecase.dart";
import "package:eazifly/domain/use_cases/get_quiz_users_answer_usecase.dart";
import "package:eazifly/domain/use_cases/get_report_questions_usecase.dart";
import "package:eazifly/domain/use_cases/get_session_assignment_usecase.dart";
import "package:eazifly/domain/use_cases/get_session_assignmets_usecase.dart";
import "package:eazifly/domain/use_cases/get_session_details_usecase.dart";
import "package:eazifly/domain/use_cases/get_session_reports_usecase.dart";
import "package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart";
import "package:eazifly/domain/use_cases/get_student_assignment_usecase.dart";
import "package:eazifly/domain/use_cases/get_user_assignment_usecase.dart";
import "package:eazifly/domain/use_cases/get_user_feedback_usecase.dart";
import "package:eazifly/domain/use_cases/get_user_quizzes_usecase.dart";
import "package:eazifly/domain/use_cases/get_user_reports_usecase.dart";
import "package:eazifly/domain/use_cases/get_user_sessions_usecase.dart";
import "package:eazifly/domain/use_cases/instructor_availability_usecase.dart";
import "package:eazifly/domain/use_cases/make_feedback_read_usecase.dart";
import "package:eazifly/domain/use_cases/post_cancel_session_entities.dart";
import "package:eazifly/domain/use_cases/post_question_usecase.dart";
import "package:eazifly/domain/use_cases/post_quiz_usecase.dart";
import "package:eazifly/domain/use_cases/post_quiz_with_new_question_usecase.dart";
import "package:eazifly/domain/use_cases/post_session_assignment_usecase.dart";
import "package:eazifly/domain/use_cases/post_session_report_usecase.dart";
import "package:eazifly/domain/use_cases/post_withdraw_request_usecase.dart";
import "package:eazifly/domain/use_cases/read_notification_usecase.dart";
import "package:eazifly/domain/use_cases/regenerate_quiz_usecase.dart";
import "package:eazifly/domain/use_cases/send_messages_usecase.dart";
import "package:eazifly/domain/use_cases/show_all_hosts_usecase.dart";
import "package:eazifly/domain/use_cases/show_instructor_profile_usecase.dart";
import "package:eazifly/domain/use_cases/show_user_profile_usecase.dart";
import "package:eazifly/domain/use_cases/update_fcm_token_usecase.dart";
import "package:eazifly/domain/use_cases/update_profile_usecase.dart";
import "package:eazifly/domain/use_cases/update_question_usecase.dart";
import "package:eazifly/domain/use_cases/update_session_assignment_usecase.dart";
import "package:eazifly/domain/use_cases/usecases.dart";
import "package:eazifly/presentation/controller/chats/chats_cubit.dart";
import "package:eazifly/presentation/controller/crash_test_controller/crashtest_cubit.dart";
import "package:eazifly/presentation/controller/home_page/home_page_cubit.dart";
import "package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart";
import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:get_it/get_it.dart";

import "../../data/models/activity_model_system/repo/base_activity_repo.dart";
import "../../domain/use_cases/add_meeting_session_content_after_session.dart";
import "../../domain/use_cases/change_session_status_to_ended.dart";
import "../../domain/use_cases/change_session_status_to_missed.dart";
import "../../domain/use_cases/get_games_categories_usecase.dart";
import "../../domain/use_cases/get_games_usecase.dart";
import "../../domain/use_cases/get_instructor_max_age_usecase.dart";
import "../../domain/use_cases/get_meeting_url_usecase.dart";
import "../../domain/use_cases/get_rate_options_use_case.dart";
import "../../domain/use_cases/get_session_content_using_session_id_usecase.dart";
import "../../domain/use_cases/rate_meeting_session_use_case.dart";
import "../../domain/use_cases/show_report_question_usecase.dart";
import "../../domain/use_cases/update_instructor_max_gender_usecase.dart";
import "../../presentation/controller/lecture/lecture_cubit.dart";

GetIt sl = GetIt.instance;

class ServiceLocator {
  Future<void> init() async {
    sl.registerLazySingleton<BaseRemoteDataSource>(() => RemoteDataSource());
    sl.registerLazySingleton<BaseRepository>(
      () => Repository(baseRemoteDataSource: sl()),
    );
    sl.registerLazySingleton(() => LoginUseCase(baseRepository: sl()));
    // sl.registerLazySingleton(
    //   () => ChangeSessionStatusUsecase(baseRepository: sl()),
    // );
    sl.registerLazySingleton(() => GetMySessionsUseCase(baseRepository: sl()));
    sl.registerLazySingleton(() => GetMyStudentsUseCase(baseRepository: sl()));
    sl.registerLazySingleton(() => GetProgramsUseCase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => ShowUserProfileUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetUserFeedbackUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetQuestionUsecase(baseRepository: sl()));
    sl.registerLazySingleton(() => PostQuestionUsecase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => ChangeQuestionStatusUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetProgramQuestionUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => UpdateQuestionUsecase(baseRepository: sl()));
    sl.registerLazySingleton(() => PostQuizUsecase(baseRepository: sl()));
    sl.registerLazySingleton(() => RegenerateQuizUsecase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => GetUserAssignmentUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetAssignedPaymentMethodUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetSessionAssignmentUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => PostSessionAssignmentUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => PostCancelSessionUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => UpdateSessionAssignmentUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetUserSessionsUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetHomeQuizzesUsecase(baseRepository: sl()));
    sl.registerLazySingleton(() => GetQuizUsecase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => GetSessionsUsingProgramIdUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetProgramQuizzesUsingProgramIdUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetUserQuizzesUseCase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => GetStudentAssignmentUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => DestroyAvailabilityTimeUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => InstructorAvailabilityUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetProgramDetailsUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetCancelSessionReasonUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetMyRequestsUsecase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => PostWithdrawRequestUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => MakeFeedbackReadUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetAvalabilityUsecase(baseRepository: sl()));
    sl.registerLazySingleton(() => UpdateFcmTokenUsecase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => PostQuizWithNewQuestionUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetAssignmentDetailsUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetLatestNotificationUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetMessagesUsecase(baseRepository: sl()));
    sl.registerLazySingleton(() => SendMessagesUsecase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => ReadNotificationUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetOldChatsUsecase(baseRepository: sl()));
    sl.registerLazySingleton(() => GetUserReportsUseCase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => GetAvailablePaymentMethodUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => AssignPaymentMethodUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetSessionDetailsUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetProgramUsersUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => AssignUsersToQuizUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => ChangePasswordUseCase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => AddInstructorNewHostUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => ShowInstructorProfileUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => ShowAllHostsUseCase(baseRepository: sl()));
    sl.registerLazySingleton(() => UpdateProfileUsecase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => DeleteAssignedPaymentMethodUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => AssignFavouritePaymentMethodUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetSessionContentUsingSessionIdUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => AddMeetingSessionContentAfterSessionUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetSessionAssignmentsUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetReportQuestionsUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => ShowReportQuestionsUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetRateOptionsUseCase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => PosSessionReportUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetSessionReportsUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => CheckChatUsecase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => GetInstructorMaxGenderAgeUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => UpdateInstructorMaxGenderAgeUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => RateMeetingSessionUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetCancelationRequestsUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetQuizUsersAnswerUsecase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetGamesCategoriesUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => ChangeSessionStatusToMissedUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetMeetingUrlUseCase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => ChangeSessionStatusToEndedUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetPendingLinksUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => ChangeSessionStatusToStartedUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetGamesUseCase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => GetAllActivityFoldersUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetFolderByIdUsecase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => GetAllActivitiesUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetActivityByIdUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(() => GetAllWordWallUseCase(baseRepository: sl()));
    sl.registerLazySingleton(
      () => GetWordWallByIdUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton<IActivityRepository>(() => ActivityRepository());
    sl.registerLazySingleton(
      () => GetFlashCardByIdUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => GetAllFlashCardsUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => AssignUserToActivityUseCase(baseRepository: sl()),
    );
    sl.registerLazySingleton(
      () => SearchActivityAndFoldersUseCase(baseRepository: sl()),
    );

    sl.registerLazySingleton(() => FirebaseCrashlytics.instance);
    sl.registerLazySingleton(() => CrashlyticsService(sl()));

    sl.registerFactory(() => CrashtestCubit(sl()));
    sl.registerLazySingleton(
      () => HomePageCubit(
        getMySessionsUseCase: sl(),
        getProgramQuestionUsecase: sl(),
        updateFcmTokenUsecase: sl(),
        checkChatUsecase: sl(),
        changeSessionStatusToEndedUseCase: sl(),
        changeSessionStatusToStartedUseCase: sl(),
        changeSessionStatusToMissedUseCase: sl(),
        getMeetingUrlUseCase: sl(),
      ),
    );
    sl.registerLazySingleton(
      () => LectureCubit(
        activityRepository: sl(),
        getReportQuestionsUseCase: sl(),
        getSessionAssignmentUsecase: sl(),
        getCancelSessionReasonUsecase: sl(),
        getProgramQuizzesUsingProgramIdUsecase: sl(),
        getSessionsUsingProgramIdUseCase: sl(),
        getUserReportsUseCase: sl(),
        postCancelSessionUsecase: sl(),
        getSessionDetailsUseCase: sl(),
        getUserFeedbackUseCase: sl(),
        addMeetingSessionContentAfterSessionUseCase: sl(),
        getSessionContentUsingSessionIdUseCase: sl(),
        getAllActivityFoldersUseCase: sl(),
        getFolderByIdUseCase: sl(),
        // getActivityByIdUseCase: sl(),
        assignUserToActivityUseCase: sl(),
        searchActivityAndFoldersUseCase: sl(),
        getAllFlashCardsUseCase: sl(),
        // getFlashCardByIdUseCase: sl(),
        // getWordWallByIdUseCase: sl(),

        // getGamesUseCase: sl(),
        // getGamesCategoriesUseCase: sl(),
      ),
    );
    sl.registerLazySingleton(
      () => TestsAndDeliveryCubit(
        getAssignmentDetailsUsecase: sl(),
        getHomeQuizzesUsecase: sl(),
        getQuizUsecase: sl(),
        getUserAssignmentUsecase: sl(),
        getQuizUsersAnswerUsecase: sl(),
      ),
    );
    sl.registerLazySingleton(
      () => ChatsCubit(
        getMessagesUseCase: sl(),
        // getMyStudentsUseCase: sl(),
        sendMessagesUsecase: sl(),
        getOldChatsUsecase: sl(),
      ),
    );
  }
}
