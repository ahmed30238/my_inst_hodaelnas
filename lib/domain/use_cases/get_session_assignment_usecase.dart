import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_session_assignment.dart';

class GetSessionAssignmentUsecase
    extends
        BaseUseCase<
          GetSessionAssignmentEntities,
          GetSessionAssignmentParameters
        > {
  BaseRepository baseRepository;
  GetSessionAssignmentUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetSessionAssignmentEntities>> call({
    required GetSessionAssignmentParameters parameter,
  }) async {
    return await baseRepository.getSessionAssignment(
      sessionId: parameter.sessionId,
    );
  }
}

class GetSessionAssignmentParameters {
  final int sessionId;

  GetSessionAssignmentParameters({required this.sessionId});
}
