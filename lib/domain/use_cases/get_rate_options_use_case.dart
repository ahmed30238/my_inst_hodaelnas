import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/domain/entities/get_rate_options_entity.dart';

import '../../core/general_failure/failure.dart';
import '../base_repo/repo.dart';

class GetRateOptionsUseCase
    extends BaseUseCase<GetRateOptionsEntity, NoParameter> {
  final BaseRepository baseRepository;

  GetRateOptionsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetRateOptionsEntity>> call({
    required NoParameter parameter,
  }) async {
    return await baseRepository.getRateOptions();
  }
}
