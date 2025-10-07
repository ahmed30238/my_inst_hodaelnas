import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_instructor_max_gender_age_entities.dart';

import '../../data/models/instructor_max_gender_age/update_instructor_max_gender_age_to_json.dart';

class UpdateInstructorMaxGenderAgeUseCase
    extends
        BaseUsecase<
          GetInstructorMaxGenderAgeEntity,
          UpdateInstructorMaxGenderAgeParameters
        > {
  BaseRepository baseRepository;

  UpdateInstructorMaxGenderAgeUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetInstructorMaxGenderAgeEntity>> call({
    required UpdateInstructorMaxGenderAgeParameters parameter,
  }) async {
    return await baseRepository.updateInstructorMaxGenderAge(
      data: parameter.data,
    );
  }
}

class UpdateInstructorMaxGenderAgeParameters {
  final UpdateInstructorMaxGenderAgeToJson data;

  UpdateInstructorMaxGenderAgeParameters({required this.data});
}
