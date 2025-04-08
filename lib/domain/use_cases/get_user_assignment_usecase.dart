// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_user_assignment_entities.dart';

class GetUserAssignmentUsecase
    extends BaseUsecase<GetUserAssignmentEntities, NoParameter> {
  BaseRepository baseRepository;
  GetUserAssignmentUsecase({
    required this.baseRepository,
  });

  @override
  Future<Either<Failure, GetUserAssignmentEntities>> call(
      {required NoParameter parameter}) async {
    return await baseRepository.getUserAssignment();
  }
}
