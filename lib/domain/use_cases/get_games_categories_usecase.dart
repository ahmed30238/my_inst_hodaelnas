import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_games_categories.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

class GetGamesCategoriesUseCase
    extends BaseUseCase<GetGamesCategoriesEntity, PaginationParameters> {
  final BaseRepository baseRepository;

  GetGamesCategoriesUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetGamesCategoriesEntity>> call({
    required PaginationParameters parameter,
  }) async {
    return await baseRepository.getGamesCategories(
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
    );
  }
}
