import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/quiz/assign_user_to_quiz_model.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/assign_users_to_quiz_entities.dart';

class AssignUsersToQuizUsecase
    extends
        BaseUseCase<AssignUsersToQuizEntities, AssignUsersToQuizParameters> {
  final BaseRepository baseRepository;
  AssignUsersToQuizUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, AssignUsersToQuizEntities>> call({
    required AssignUsersToQuizParameters parameter,
  }) async {
    return await baseRepository.assignUsersToQuiz(data: parameter.data);
  }
}

class AssignUsersToQuizParameters {
  final AssignUsersToQuizToJson data;

  AssignUsersToQuizParameters({required this.data});
}
