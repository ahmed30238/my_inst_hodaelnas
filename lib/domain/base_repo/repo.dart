import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/entities/delete_feedback_entities.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:eazifly/domain/entities/get_questions_entities.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:eazifly/domain/entities/login_entities.dart';
import 'package:eazifly/domain/entities/post_feedback_entities.dart';
import 'package:eazifly/domain/entities/show_user_profile_entities.dart';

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
    required int programId,
  });
}
