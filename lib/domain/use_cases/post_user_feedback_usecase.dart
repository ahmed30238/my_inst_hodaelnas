import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_feedback_entities.dart';

class PostUserFeedbackUsecase
    extends BaseUseCase<PostFeedbackEntities, PostUserFeedbackParameters> {
  BaseRepository baseRepository;
  PostUserFeedbackUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, PostFeedbackEntities>> call({
    required PostUserFeedbackParameters parameter,
  }) async {
    return await baseRepository.postFeedback(
      userId: parameter.userId,
      feedback: parameter.feedback,
    );
  }
}

class PostUserFeedbackParameters {
  final int userId;
  final String feedback;

  PostUserFeedbackParameters({required this.userId, required this.feedback});
}
