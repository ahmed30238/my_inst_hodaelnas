import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/core/no_return_data_model/no_return_data_entity.dart';
import 'package:eazifly/domain/base_repo/repo.dart';

class AssignUserToActivityUseCase
    extends BaseUseCase<NoReturnDataEntity, AssignUserToActivityParameters> {
  BaseRepository baseRepository;

  AssignUserToActivityUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, NoReturnDataEntity>> call({
    required AssignUserToActivityParameters parameter,
  }) async {
    return await baseRepository.assignUserToActivity(
      activityId: parameter.activityId,
      userIds: parameter.userIds,

    );
  }
}

class AssignUserToActivityParameters {
  final int activityId;
  final List<int> userIds;

  AssignUserToActivityParameters({
    required this.activityId,
    required this.userIds,
  });
}
