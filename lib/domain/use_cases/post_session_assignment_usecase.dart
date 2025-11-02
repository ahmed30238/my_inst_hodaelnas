import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/sessions/assignment/store_assignment_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_session_assignment_entities.dart';

class PostSessionAssignmentUsecase
    extends
        BaseUseCase<
          PostSessionAssignmentEntities,
          PostSessionAssignmentParameters
        > {
  final BaseRepository baseRepository;

  PostSessionAssignmentUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, PostSessionAssignmentEntities>> call({
    required PostSessionAssignmentParameters parameter,
  }) async {
    return await baseRepository.postSessionAssignment(data: parameter.data);
  }
}

class PostSessionAssignmentParameters {
  final PostSessionAssignmentTojson data;

  PostSessionAssignmentParameters({required this.data});
}
