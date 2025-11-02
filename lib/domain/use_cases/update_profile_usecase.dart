import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/auth/update_profile_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/update_profile_entities.dart';

class UpdateProfileUsecase
    extends BaseUseCase<UpdateProfileEntity, UpdateProfileParameters> {
  final BaseRepository baseRepository;

  UpdateProfileUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, UpdateProfileEntity>> call({
    required UpdateProfileParameters parameter,
  }) async {
    return await baseRepository.updateProfile(data: parameter.data);
  }
}

class UpdateProfileParameters {
  final UpdateProfileTojson data;
  UpdateProfileParameters({required this.data});
}
