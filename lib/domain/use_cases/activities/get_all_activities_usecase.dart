import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/get_allactivities_entity.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

class GetAllActivitiesUseCase
    extends BaseUseCase<GetAllActivitiesEntity, PaginationParameters> {
  BaseRepository baseRepository;

  GetAllActivitiesUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetAllActivitiesEntity>> call({
    required PaginationParameters parameter,
  }) async {
    return await baseRepository.getAllActivities(
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
    );
  }
}
