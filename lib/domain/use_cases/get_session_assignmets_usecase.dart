import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_session_assignment_entities.dart';

class GetSessionAssignmetsUsecase extends BaseUsecase<
    GetSessionAssignmentsEntities, GetSessionAssignmentsParameters> {
  final BaseRepository baseRepository;

  GetSessionAssignmetsUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, GetSessionAssignmentsEntities>> call(
      {required GetSessionAssignmentsParameters parameter}) async {
   return await baseRepository.getSessionAssignments(sessionId: parameter.sessionId);
  }
}

class GetSessionAssignmentsParameters {
  final int sessionId;
  GetSessionAssignmentsParameters({required this.sessionId});
}
