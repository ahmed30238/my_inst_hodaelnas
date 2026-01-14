import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/search/search_activity_and_folders_entity.dart';

class SearchActivityAndFoldersUseCase
    extends BaseUseCase<SearchActivityAndFoldersEntity, SearchActivityAndFoldersParameters> {
  BaseRepository baseRepository;

  SearchActivityAndFoldersUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, SearchActivityAndFoldersEntity>> call({
    required SearchActivityAndFoldersParameters parameter,
  }) async {
    return await baseRepository.searchActivityAndFolders(
      search: parameter.search,
    );
  }
}

class SearchActivityAndFoldersParameters {
  final String search;

  SearchActivityAndFoldersParameters({required this.search});
}
