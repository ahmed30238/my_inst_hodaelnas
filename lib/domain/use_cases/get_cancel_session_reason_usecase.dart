import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';

class GetCancelSessionReasonUsecase
    extends BaseUseCase<GetCancelSessionReasonEntities, NoParameter> {
  BaseRepository baseRepository;
  GetCancelSessionReasonUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetCancelSessionReasonEntities>> call({
    required NoParameter parameter,
  }) async {
    return await baseRepository.getCancelSessionReason();
  }
}
