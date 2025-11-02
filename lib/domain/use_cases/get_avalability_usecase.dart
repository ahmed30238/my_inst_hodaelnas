import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_availability_entities.dart';

class GetAvalabilityUsecase
    extends BaseUseCase<GetAvailabilityEntities, NoParameter> {
  final BaseRepository baseRepository;
  GetAvalabilityUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetAvailabilityEntities>> call({
    required NoParameter parameter,
  }) async {
    return await baseRepository.getAvailability();
  }
}
