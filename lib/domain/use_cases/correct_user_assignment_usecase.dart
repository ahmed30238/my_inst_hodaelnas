import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/correct_user_assignment_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/correct_user_assignment_entities.dart';

class CorrectUserAssignmentUsecase
    extends
        BaseUseCase<
          CorrectUserAssignmentEntities,
          CorrectUserAssignmentParameters
        > {
  final BaseRepository baseRepository;

  CorrectUserAssignmentUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, CorrectUserAssignmentEntities>> call({
    required CorrectUserAssignmentParameters parameter,
  }) async {
    return await baseRepository.correctUserAssignment(
      assignmentId: parameter.assignmentId,
      data: parameter.data,
    );
  }
}

class CorrectUserAssignmentParameters {
  final CorrectUserAssignmentTojson data;
  final int assignmentId;

  CorrectUserAssignmentParameters({
    required this.assignmentId,
    required this.data,
  });
}
