class EndPoints {
  EndPoints._();
  static const getMySesionsEndPoints = "my-sessions";
  static const getMyStudentsEndPoints = "my-students";
  static const getMyProgramsEndPoints = "my-programs";
  static String getUserProfileEndPoints(
          {required int userId, required int programId}) =>
      "user/profile?user_id=$userId&program_id=$programId";
  static String getUserFeedback({required int id}) => "user/feedback/$id";
  static const postFeedBack = "user/feedback/store";
  static const login = "login";
}
