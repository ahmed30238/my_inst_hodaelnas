import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_assignment_details_entities.dart';

class GetAssignmentDetailsUsecase
    extends
        BaseUseCase<
          GetAssignmentDetailsEntities,
          GetAssignmentDetailsParameters
        > {
  final BaseRepository baseRepository;
  GetAssignmentDetailsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetAssignmentDetailsEntities>> call({
    required GetAssignmentDetailsParameters parameter,
  }) async {
    return await baseRepository.getAssignmentDetails(
      assignmentId: parameter.assignmentId,
    );
  }
}

class GetAssignmentDetailsParameters {
  final int assignmentId;

  GetAssignmentDetailsParameters({required this.assignmentId});
}
