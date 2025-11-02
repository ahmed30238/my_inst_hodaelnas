import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_cancelation_requests_entities.dart';

class GetCancelationRequestsUsecase
    extends BaseUseCase<GetCancelationRequestsEntity, NoParameter> {
  final BaseRepository baseRepository;

  GetCancelationRequestsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetCancelationRequestsEntity>> call({
    required NoParameter parameter,
  }) async {
    return await baseRepository.getCancelationRequests();
  }
}
