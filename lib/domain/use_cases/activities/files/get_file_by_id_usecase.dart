import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/files/get_file_by_id_entity.dart';

class GetFileByIdUseCase
    extends BaseUseCase<GetFileByIdEntity, GetFileByIdParameters> {
  BaseRepository baseRepository;

  GetFileByIdUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetFileByIdEntity>> call({
    required GetFileByIdParameters parameter,
  }) async {
    return await baseRepository.getFileById(
      fileId: parameter.fileId,
    );
  }
}

class GetFileByIdParameters {
  final int fileId;

  GetFileByIdParameters({required this.fileId});
}
