import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/get_folder_by_id_entity.dart';

class GetFolderByIdUsecase
    extends BaseUseCase<GetFolderByIdEntity, GetFolderByIdParameters> {
  BaseRepository baseRepository;

  GetFolderByIdUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetFolderByIdEntity>> call({
    required GetFolderByIdParameters parameter,
  }) async {
    return await baseRepository.getFolderById(folderId: parameter.folderId);
  }
}

class GetFolderByIdParameters {
  final int folderId;

  GetFolderByIdParameters({required this.folderId});
}
