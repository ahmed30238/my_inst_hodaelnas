import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/make_feedback_read_entities.dart';

class MakeFeedbackReadUsecase
    extends BaseUseCase<MakeFeedbackReadEntities, MakeFeedbackReadParameters> {
  final BaseRepository baseRepository;

  MakeFeedbackReadUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, MakeFeedbackReadEntities>> call({
    required MakeFeedbackReadParameters parameter,
  }) async {
    return await baseRepository.makeFeedBackRead(
      feedbackId: parameter.feedbackId,
    );
  }
}

class MakeFeedbackReadParameters {
  final int feedbackId;

  MakeFeedbackReadParameters({required this.feedbackId});
}
