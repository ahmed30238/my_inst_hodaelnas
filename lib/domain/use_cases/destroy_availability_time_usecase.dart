import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/destroy_availability_time_entities.dart';

class DestroyAvailabilityTimeUsecase
    extends
        BaseUseCase<
          DestroyAvailabilityTimeEntities,
          DestroyAvailabilityTimeParameters
        > {
  final BaseRepository baseRepository;
  DestroyAvailabilityTimeUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, DestroyAvailabilityTimeEntities>> call({
    required DestroyAvailabilityTimeParameters parameter,
  }) async {
    return await baseRepository.destroyAvailabilityTime(
      timeSlotId: parameter.timeSlotId,
    );
  }
}

class DestroyAvailabilityTimeParameters {
  final int timeSlotId;
  DestroyAvailabilityTimeParameters({required this.timeSlotId});
}
