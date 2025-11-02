import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/assignments_entity.dart';

class GetStudentAssignmentUseCase
    extends
        BaseUseCase<
          GeneralAssignmentsListEntity,
          GetStudentAssignmentParameters
        > {
  final BaseRepository baseRepository;

  GetStudentAssignmentUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralAssignmentsListEntity>> call({
    required GetStudentAssignmentParameters parameter,
  }) async {
    return await baseRepository.getStudentAssignment(
      programId: parameter.programId,
      userId: parameter.userId,
    );
  }
}

class GetStudentAssignmentParameters {
  final int programId;
  final int userId;

  GetStudentAssignmentParameters({
    required this.programId,
    required this.userId,
  });
}
