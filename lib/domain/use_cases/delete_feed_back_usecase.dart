// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/delete_feedback_entities.dart';

class DeleteFeedBackUsecase
    extends BaseUsecase<DeleteFeedbackEntities, DeleteFeedBackParameters> {
  BaseRepository baseRepository;
  DeleteFeedBackUsecase({
    required this.baseRepository,
  });
  @override
  Future<Either<Failure, DeleteFeedbackEntities>> call(
      {required DeleteFeedBackParameters parameter}) async {
    return await baseRepository.deleteFeedback(
        feedBackId: parameter.feedbackId);
  }
}

class DeleteFeedBackParameters {
  final int feedbackId;

  DeleteFeedBackParameters({required this.feedbackId});
}
