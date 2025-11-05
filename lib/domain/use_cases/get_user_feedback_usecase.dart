// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';

class GetUserFeedbackUsecase
    extends
        BaseUseCase<GeneralFeedbacksListEntities, GetUserFeedbackParameters> {
  BaseRepository baseRepository;

  GetUserFeedbackUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralFeedbacksListEntities>> call({
    required GetUserFeedbackParameters parameter,
  }) async {
    return await baseRepository.getUserFeedback(userId: parameter.userId);
  }
}

class GetUserFeedbackParameters {
  final int userId;
  final int currentPage;
  final int perPage;

  GetUserFeedbackParameters({
    required this.userId,
    required this.perPage,
    required this.currentPage,
  });
}
