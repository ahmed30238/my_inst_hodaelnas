import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/word_wall/get_all_word_wall.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

class GetAllWordWallUseCase
    extends BaseUseCase<GetAllWordWallEntity, PaginationParameters> {
  BaseRepository baseRepository;

  GetAllWordWallUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetAllWordWallEntity>> call({
    required PaginationParameters parameter,
  }) async {
    return await baseRepository.getAllWordWall(
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
    );
  }
}
