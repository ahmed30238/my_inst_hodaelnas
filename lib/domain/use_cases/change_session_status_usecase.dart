// import 'package:dartz/dartz.dart';
// import 'package:eazifly/core/base_usecase/base_usecase.dart';
// import 'package:eazifly/core/general_failure/failure.dart';
// import 'package:eazifly/data/models/home/change_session_status/change_session_status_tojson.dart';
// import 'package:eazifly/domain/base_repo/repo.dart';
// import 'package:eazifly/domain/entities/change_session_status_entity.dart';
//
// class ChangeSessionStatusUsecase extends BaseUsecase<ChangeSessionStatusEntity,
//     ChangeSessionStatusParameters> {
//   final BaseRepository baseRepository;
//
//   ChangeSessionStatusUsecase({required this.baseRepository});
//
//   @override
//   Future<Either<Failure, ChangeSessionStatusEntity>> call(
//       {required ChangeSessionStatusParameters parameter}) async {
//     return await baseRepository.changeSessionStatus(data: parameter.data);
//   }
// }
//
import '../../data/models/home/change_session_status/change_session_status_tojson.dart';

class ChangeSessionStatusParameters {
  final ChangeSessionStatusToJson data;

  ChangeSessionStatusParameters({required this.data});
}
