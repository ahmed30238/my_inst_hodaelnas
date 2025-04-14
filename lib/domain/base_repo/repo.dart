import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/quiz/post_quiz_model.dart';
import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/correct_user_assignment_tojson.dart';
import 'package:eazifly/data/models/sessions/assignment/store_assignment_tojson.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/domain/entities/change_question_status_entities.dart';
import 'package:eazifly/domain/entities/correct_user_assignment_entities.dart';
import 'package:eazifly/domain/entities/delete_feedback_entities.dart';
import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
import 'package:eazifly/domain/entities/get_home_quizzes_entities.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:eazifly/domain/entities/get_program_question_entities.dart';
import 'package:eazifly/domain/entities/get_program_quizzes_using_program_id_entities.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:eazifly/domain/entities/get_questions_entities.dart';
import 'package:eazifly/domain/entities/get_quiz_entities.dart';
import 'package:eazifly/domain/entities/get_session_assignment.dart';
import 'package:eazifly/domain/entities/get_sessions_using_program_id_entities.dart';
import 'package:eazifly/domain/entities/get_student_assignment_entities.dart';
import 'package:eazifly/domain/entities/get_user_assignment_entities.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/get_user_quizzes_entities.dart';
import 'package:eazifly/domain/entities/get_user_session_entities.dart';
import 'package:eazifly/domain/entities/login_entities.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:eazifly/domain/entities/post_feedback_entities.dart';
import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:eazifly/domain/entities/post_quiz_entities.dart';
import 'package:eazifly/domain/entities/post_session_assignment_entities.dart';
import 'package:eazifly/domain/entities/regenerate_quiz_entities.dart';
import 'package:eazifly/domain/entities/show_user_profile_entities.dart';
import 'package:eazifly/domain/entities/update_question_entities.dart';
import 'package:eazifly/domain/entities/update_session_assignment_entities.dart';

abstract class BaseRepository {
  Future<Either<Failure, LoginEntities>> login(
      {required String email, required String password});
  Future<Either<Failure, GetMySessionsEntities>> getMySession();
  Future<Either<Failure, GetMyStudentsEntities>> getMyStudents();
  Future<Either<Failure, GetProgramEntities>> getPrograms();
  Future<Either<Failure, ShowUserProfileEntities>> showUserProfile({
    required int userId,
    required int programId,
  });
  Future<Either<Failure, GetUserFeedbackEntities>> getUserFeedback({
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
  Future<Either<Failure, GetProgramQuestionEntities>> getProgramQustions({
    required int programId,
  });
  Future<Either<Failure, PostQuizEntities>> postQuiz({
    required PostQuizDataToJson data,
  });
  Future<Either<Failure, RegenerateQuizEntities>> regenerateQuiz({
    required int quizId,
  });
  Future<Either<Failure, GetUserAssignmentEntities>> getUserAssignment();
  Future<Either<Failure, GetSessionAssignmentEntities>> getSessionAssignment(
      {required int sessionId});
  Future<Either<Failure, GetCancelSessionReasonEntities>>
      getCancelSessionReason();
  Future<Either<Failure, CorrectUserAssignmentEntities>> correctUserAssignment({
    required CorrectUserAssignmentTojson data,
    required int assignmentId,
  });
  Future<Either<Failure, PostSessionAssignmentEntities>> postSessionAssignment(
      {required PostSessionAssignmentTojson data});
  Future<Either<Failure, UpdateSessionAssignmentEntities>>
      updateSessionAssignment({
    required PostSessionAssignmentTojson data,
    required int assignmentId,
  });
  Future<Either<Failure, GetHomeQuizzesEntities>> getHomeQuizzes();
  Future<Either<Failure, GetSessionsUsingProgramIdEntities>>
      getSessionsUsingProgramId({required int programId});
  Future<Either<Failure, GetProgramQuizzesUsingProgramIdEntities>>
      getQuizzesUsingProgramId({required int programId});
  Future<Either<Failure, GetUserQuizzesEntities>> getUserQuizzes(
      {required int programId, required int userId});
  Future<Either<Failure, GetStudentAssignmentEntities>> getStudentAssignment(
      {required int programId, required int userId});
  Future<Either<Failure, GetQuizEntities>> getQuiz({required int quizId});
  Future<Either<Failure, PostCancelSessionEntities>> postCancelSession(
      {required PostCancelSessionToJson data});
  Future<Either<Failure, GetUserSessionEntities>> getUserSessions({
    required int userId,
    required int programId,
  });
}

class QuestionDataToJson {
  final List<Question> questions;

  QuestionDataToJson({required this.questions});

  Map<String, dynamic> toJson() {
    return {
      'questions': questions.map((question) => question.toJson()).toList(),
    };
  }
}

class Question {
  final String type;
  final String level;
  final int mark;
  final int programId;
  final QuestionContent ar;
  final QuestionContent en;
  final List<QuestionOption> options;

  Question({
    required this.type,
    required this.level,
    required this.mark,
    required this.programId,
    required this.ar,
    required this.en,
    required this.options,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'level': level,
      'mark': mark,
      'program_id': programId,
      'ar': ar.toJson(),
      'en': en.toJson(),
      'options': options.map((option) => option.toJson()).toList(),
    };
  }
}

class QuestionContent {
  final String title;

  QuestionContent({required this.title});

  Map<String, dynamic> toJson() {
    return {
      'title': title,
    };
  }
}

class QuestionOption {
  final String optionStatus;
  final QuestionContent ar;
  final QuestionContent en;

  QuestionOption({
    required this.optionStatus,
    required this.ar,
    required this.en,
  });

  Map<String, dynamic> toJson() {
    return {
      'option_status': optionStatus,
      'ar': ar.toJson(),
      'en': en.toJson(),
    };
  }
}
