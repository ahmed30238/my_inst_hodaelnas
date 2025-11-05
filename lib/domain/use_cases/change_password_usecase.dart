import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/auth/chane_password_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/change_password_entities.dart';

class ChangePasswordUseCase
    extends BaseUseCase<ChangePasswordEntity, ChangePasswordParameters> {
  final BaseRepository baseRepository;

  ChangePasswordUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, ChangePasswordEntity>> call({
    required ChangePasswordParameters parameter,
  }) async {
    return await baseRepository.changePassword(data: parameter.data);
  }
}

class ChangePasswordParameters {
  final ChangePasswordTojson data;

  ChangePasswordParameters({required this.data});
}
