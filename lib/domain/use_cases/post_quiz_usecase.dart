import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/quiz/post_quiz_model.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_quiz_entities.dart';

class PostQuizUsecase
    extends BaseUseCase<PostQuizDataEntities, PostQuizParameters> {
  BaseRepository baseRepository;
  PostQuizUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, PostQuizDataEntities>> call({
    required PostQuizParameters parameter,
  }) async {
    return await baseRepository.postQuiz(data: parameter.data);
  }
}

class PostQuizParameters {
  final PostQuizDataToJson data;

  PostQuizParameters({required this.data});
}
