
import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/files/get_all_files_entity.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

class GetAllFilesUseCase
    extends BaseUseCase<GetAllFilesEntity, PaginationParameters> {
  BaseRepository baseRepository;

  GetAllFilesUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetAllFilesEntity>> call({
    required PaginationParameters parameter,
  }) async {
    return await baseRepository.getAllFiles(
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
    );
  }
}
