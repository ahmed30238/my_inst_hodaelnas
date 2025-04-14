import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_student_assignment_entities.dart';

class GetStudentAssignmentUsecase extends BaseUsecase<
    GetStudentAssignmentEntities, GetStudentAssignmentParameters> {
  final BaseRepository baseRepository;

  GetStudentAssignmentUsecase({
    required this.baseRepository,
  });

  @override
  Future<Either<Failure, GetStudentAssignmentEntities>> call(
      {required GetStudentAssignmentParameters parameter}) async {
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
