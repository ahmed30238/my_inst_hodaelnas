import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/domain/base_repo/repo.dart';

class GetMySessionsUsecase
    extends BaseUsecase<GetMySessionsModel, NoParameter> {
  BaseRepository baseRepository;
  GetMySessionsUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, GetMySessionsModel>> call(
      {required NoParameter parameter}) async {
    return await baseRepository.getMySession();
  }
}
