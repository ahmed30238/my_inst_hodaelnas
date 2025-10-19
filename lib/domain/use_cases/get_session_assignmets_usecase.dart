import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';

import '../entities/get_student_assignment_entities.dart';

class GetSessionAssignmetsUsecase
    extends
        BaseUseCase<GetAssignmentsTapsEntity, GetSessionAssignmentsParameters> {
  final BaseRepository baseRepository;

  GetSessionAssignmetsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetAssignmentsTapsEntity>> call({
    required GetSessionAssignmentsParameters parameter,
  }) async {
    return await baseRepository.getSessionAssignments(
      sessionId: parameter.sessionId,
    );
  }
}

class GetSessionAssignmentsParameters {
  final int sessionId;
  final int currentPage;
  final int perPage;

  GetSessionAssignmentsParameters({
    required this.sessionId,
    required this.perPage,
    required this.currentPage,
  });
}
