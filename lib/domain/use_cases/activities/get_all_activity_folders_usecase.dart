import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';

class GetAllActivityFoldersUseCase
    extends
        BaseUseCase<
          GetAllActivityFoldersEntity,
          GetAllActivityFoldersParameters
        > {
  BaseRepository baseRepository;

  GetAllActivityFoldersUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetAllActivityFoldersEntity>> call({
    required GetAllActivityFoldersParameters parameter,
  }) async {
    return await baseRepository.getAllActivityFolders(search: parameter.search);
  }
}

class GetAllActivityFoldersParameters {
  final String? search;

  GetAllActivityFoldersParameters({this.search});
}
