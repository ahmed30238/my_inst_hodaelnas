import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/sessions/assignment/store_assignment_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/update_session_assignment_entities.dart';

class UpdateSessionAssignmentUsecase
    extends
        BaseUseCase<
          UpdateSessionAssignmentEntities,
          UpdateSessionAssignmentParameters
        > {
  final BaseRepository baseRepository;

  UpdateSessionAssignmentUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, UpdateSessionAssignmentEntities>> call({
    required UpdateSessionAssignmentParameters parameter,
  }) async {
    return await baseRepository.updateSessionAssignment(
      data: parameter.data,
      assignmentId: parameter.assignmentId,
    );
  }
}

class UpdateSessionAssignmentParameters {
  final PostSessionAssignmentTojson data;
  final int assignmentId;

  UpdateSessionAssignmentParameters({
    required this.data,
    required this.assignmentId,
  });
}
