import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/change_session_status_entity.dart';

import 'change_session_status_usecase.dart';

class ChangeSessionStatusToEndedUseCase
    extends
        BaseUseCase<ChangeSessionStatusEntity, ChangeSessionStatusParameters> {
  final BaseRepository baseRepository;

  ChangeSessionStatusToEndedUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, ChangeSessionStatusEntity>> call({
    required ChangeSessionStatusParameters parameter,
  }) async {
    return await baseRepository.changeSessionStatusToEnded(
      data: parameter.data,
    );
  }
}
