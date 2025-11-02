import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/change_session_status_entity.dart';

import 'change_session_status_usecase.dart';

class ChangeSessionStatusToMissedUseCase
    extends
        BaseUseCase<ChangeSessionStatusEntity, ChangeSessionStatusParameters> {
  final BaseRepository baseRepository;

  ChangeSessionStatusToMissedUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, ChangeSessionStatusEntity>> call({
    required ChangeSessionStatusParameters parameter,
  }) async {
    return await baseRepository.changeSessionStatusToMissed(
      data: parameter.data,
    );
  }
}
