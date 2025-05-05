import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';

class GetMySessionsUsecase
    extends BaseUsecase<GetMySessionsEntities, GetMySessionsParameters> {
  BaseRepository baseRepository;
  GetMySessionsUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, GetMySessionsEntities>> call(
      {required GetMySessionsParameters parameter}) async {
    return await baseRepository.getMySession(date: parameter.date);
  }
}

class GetMySessionsParameters {
  String? date;
  GetMySessionsParameters({this.date});
}
