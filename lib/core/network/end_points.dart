class EndPoints {
  EndPoints._();

  static String getMySessionsEndPoints({
    required int currentPage,
    required int perPage,
    String? date,
  }) {
    String url = "my-sessions?";
    url += "page=$currentPage&per_page=$perPage";
    if (date != null) {
      url += "&date=$date";
    }
    return url;
  }

  static const getMyRequests = "withdrawal/request";

  // static const changeSessionStatus = "update/session/status";
  static const changeSessionStatusToMissed = "update/session/status/missed";
  static const changeSessionStatusToEnded = "update/session/status/ended";
  static const changeSessionStatusToStarted = "update/session/status/started";
  static const postWithdrawRequest = "withdrawal/request";
  static const makeFeedbackRead = "read/feedback";
  static const getAvailability = "availability/time";
  static const updateFcmToken = "update/fcm";
  static const assignUsersToQuiz = "assign/users/to/quiz";
  static const changePassword = "change/password";
  static const checkChat = "check/chat";
  static const updateProfile = "update/profile";

  static String getSessionContentUsingSessionId({required int sessionId}) =>
      "session/content/$sessionId";

  static String getQuizUsersAnswer({required int quizId}) =>
      "get/quiz/with/student/answer/$quizId";

  static String getUserReports({
    required int userId,
    required int perPage,
    required int currentPage,
  }) => "get/user/reports/$userId?page=$currentPage&per_page=$perPage";
  static const getRequestToCancelSession = "get/requests/cancel/session";

  static String getSessionAssignments({required int sessionId}) =>
      "get/session/assignment/show/$sessionId";

  static String getSessionDetails({required int sessionId}) =>
      "get/session/details/$sessionId";

  static String getProgramUsers({
    required int programId,
    required int perPage,
    required int currentPage,
    String? name,
    String? phone,
  }) {
    String url = "get/program/users/$programId?";

    url += "page=$currentPage&per_page=$perPage";

    if (name != null && name.isNotEmpty) {
      url += "&name=$name";
    }

    if (phone != null && phone.isNotEmpty) {
      url += "&phone=$phone";
    }

    return url;
  }

  static const postQuizWithNewQuestions = "quiz/store";

  static String getOldChats({required String type, required String chatType}) =>
      "get/chats?type=$type&chat_type=$chatType";

  static String getMessages({required int chatId, required int offset}) =>
      "chat/get-message/?offset=$offset&chat_id=$chatId";
  static const sendMessages = "chat/send-message";

  static String readNotification({required int notificationID}) =>
      "notifications/read/$notificationID";

  static String getAssignmentDetails({required int assignmentId}) =>
      "get/users/assignments/$assignmentId";

  static String getMyStudentsEndPoints({
    required int currentPage,
    required int perPage,
    String? name,
    String? phone,
  }) {
    String url = "my-students?";

    url += "page=$currentPage&per_page=$perPage";

    if (name != null && name.isNotEmpty) {
      url += "&name=$name";
    }

    if (phone != null && phone.isNotEmpty) {
      url += "&phone=$phone";
    }

    return url;
  }

  static String getMyProgramsEndPoints({
    String? title,
    required bool isFilter,
  }) => !isFilter ? "my-programs" : "my-programs?title=$title";

  static String getLatestNotification({
    required String type,
    required int offset,
  }) => "notifications?type=$type&offset=$offset";
  static const getUserAssignment = "get/users/assignments";

  static String getUserSession({
    required int userId,
    required int programId,
    required int currentPage,
    required int perPage,
  }) =>
      "user/get/sessions?user_id=$userId&program_id=$programId?page=$currentPage&per_page=$perPage";

  static String getUserProfileEndPoints({
    required int userId,
    required int programId,
  }) => "user/profile?user_id=$userId&program_id=$programId";

  static String getUserFeedback({required int id}) => "user/feedback/$id";

  static String deleteFeedback({required int id}) =>
      "user/feedback/destroy/$id";
  static const postFeedBack = "user/feedback/store";

  static String getquestions({required int id}) => "question/show/$id";
  static const postQuestion = "question/store";
  static const changeQuestionStatus = "change/question/status";
  static const postQuiz = "random/quiz/store";
  static const login = "login";

  static String getProgramQuestionsEndPoint({required int programId}) =>
      "questions/$programId";

  static String updateQuestion({required int questionId}) =>
      "question/update/$questionId";

  static String regenerateQuiz({required int quizId}) =>
      "quiz/regenerate/$quizId";

  static String getSessionAssignment({required int sessionId}) =>
      "session/assignment/show/$sessionId";
  static String getCancelSessionReason = "reason/cancel/session";
  static String assignPaymentMethod = "assign/assign/payment/method";

  static String correctUserAssignment({required int assignmentId}) =>
      "correct/assignment/$assignmentId";
  static String postSessionAssignment = "session/assignment/store";

  static String getUserQuizzes({required int userId, required int programId}) =>
      "user/get/quizzes?user_id=$userId&program_id=$programId";

  static String getStudentAssignment({
    required int userId,
    required int programId,
  }) => "user/get/assignments?user_id=$userId&program_id=$programId";
  static const postCancelSession = "cancel/session/request";

  static String getHomeQuizzes({
    required int currentPage,
    required int perPage,
  }) => "home/get/quizzes?page=$currentPage&per_page=$perPage";
  static const instructorAvailability = "availability/time";

  static String destroyAvailabilityTime({required int timeSlotId}) =>
      "availability/time/destroy/$timeSlotId";

  static String getSessionUsingProgramId({
    required int programId,
    required int currentPage,
    required int perPage,
  }) => "get/program/sessions/$programId?page=$currentPage&per_page=$perPage";

  static String getProgramQuizUsingProgramId({required int programId}) =>
      "get/program/quezzes/$programId";

  static String getProgramDetails({required int programId}) =>
      "program/$programId";
  static const getAvailablePaymentMethod = "available/payment/method";
  static const getAssignedPaymentMethod = "get/assign/payment/method";

  static String getReportQuestions({
    required int perPage,
    required int currentPage,
    required int programId,
  }) =>
      "get/report/questions?page=$currentPage&per_page=$perPage&program_id=$programId";

  static String showReportQuestions({
    required String reportMakerType,
    required String reportForType,
    required int reportMakerId,
    required int reportForId,
    required int meetingSessionId,
  }) =>
      "report/questions?report_maker_type=$reportMakerType&report_for_type=$reportForType&report_maker_id=$reportMakerId&report_for_id=$reportForId&meeting_session_id=$meetingSessionId";

  static String assignFavouritePaymentMethod({required int paymentMethodId}) =>
      "make/payment/method/default/$paymentMethodId";

  static String deleteAssignedPaymentMethod({required int paymentMethodId}) =>
      "destroy/assign/payment/method/$paymentMethodId";

  static String getSessionReports({required int sessionId}) =>
      "get/session/reports/$sessionId";
  static const postSessionReport = "session/make/report";

  static String getQuiz({required int quizId}) =>
      "home/get/quiz/details/$quizId";

  static String updateSessionAssignment({required int assignmentId}) =>
      "session/assignment/update/$assignmentId";

  static String showInstructorProfile({required int instructorId}) =>
      "show/profile/$instructorId";

  static const showAllHosts = "all/hosts";

  static String getMeetingUrl({required int sessionId}) =>
      "get/meeting/url/$sessionId";

  static const addInstructorNewHosts = "meeting/host/links";
  static const addMeetingSessionContentAfterSession = "session/assign/content";
  static const rateMeetingSession = "rate/meeting/session";
  static const updateInstructorMaxGenderAge = "update/max/gender/age";
  static const rateOptions = "rate/option";

  static String getInstructorMaxGenderAge({required int instructorId}) =>
      "get/max/gender/age/$instructorId";

  static String getGamesCategories({
    required int perPage,
    required int currentPage,
  }) => "word/wall/games/category?page=$currentPage&per_page=$perPage";

  static String getPendingLinks({
    String? status,
    required int perPage,
    required int currentPage,
  }) {
    String url = "pending/links?";
    url += "page=$currentPage&per_page=$perPage";
    if (status != null) {
      url += "&status=$status";
    }
    return url;
  }

  static String getGames({
    required int programId,
    required int perPage,
    required int currentPage,
  }) =>
      "word/wall/games?program_id=$programId&page=$currentPage&per_page=$perPage";

  /// activities
  static String getAllActivityFolders({String? search}) {
    String url = "activity-folders?";
    if (search != null && search.isNotEmpty) {
      url += "search=$search";
    }

    return url;
  }

  static String getAllWordWall({
    required int perPage,
    required int currentPage,
  }) => "activities/word/wall?page=$currentPage&per_page=$perPage";
  static String getWordWallById({required int wordWallId}) =>
      "activities/word/wall/show/$wordWallId";
  static String getFolderById({required int folderId}) =>
      "activity-folders/show/$folderId";
  static String getActivityById({required int activityId}) =>
      "activities/show/$activityId";
  static String getFlashCardById({required int flashCardId}) =>
      "activities/flash-card/show/$flashCardId";
  static String getAllActivities({
    required int perPage,
    required int currentPage,
  }) => "activities?page=$currentPage&per_page=$perPage";
  static String getAllFlashCards({
    required int perPage,
    required int currentPage,
  }) => "activities/flash-card?page=$currentPage&per_page=$perPage";
  static String searchActivityAndFolders({required String search}) =>
      "folders-and-activities/search?search=$search";
  static String getAllFiles({required int perPage, required int currentPage}) =>
      "activities/file?page=$currentPage&per_page=$perPage";
  static String getFileById({required int fileId}) =>
      "activities/file/show/$fileId";
  static const assignUserToActivity = "assign/users/to/activity";
}
