import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/get_activity_by_id_entity.dart';

class GetActivityByIdUseCase
    extends BaseUseCase<GetActivityByIdEntity, GetActivityByIdParameters> {
  BaseRepository baseRepository;

  GetActivityByIdUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetActivityByIdEntity>> call({
    required GetActivityByIdParameters parameter,
  }) async {
    return await baseRepository.getActivityById(
      activityId: parameter.activityId,
    );
  }
}

class GetActivityByIdParameters {
  final int activityId;

  GetActivityByIdParameters({required this.activityId});
}
