import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_my_requests_entities.dart';

class GetMyRequestsUsecase
    extends BaseUseCase<GetMyRequestsEntities, NoParameter> {
  final BaseRepository baseRepository;

  GetMyRequestsUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, GetMyRequestsEntities>> call({
    required NoParameter parameter,
  }) async {
    return await baseRepository.getMyRequests();
  }
}
