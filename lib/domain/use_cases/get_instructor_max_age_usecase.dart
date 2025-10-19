import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_instructor_max_gender_age_entities.dart';

class GetInstructorMaxGenderAgeUseCase
    extends
        BaseUseCase<
          GetInstructorMaxGenderAgeEntity,
          GetInstructorMaxGenderAgeParameters
        > {
  BaseRepository baseRepository;

  GetInstructorMaxGenderAgeUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetInstructorMaxGenderAgeEntity>> call({
    required GetInstructorMaxGenderAgeParameters parameter,
  }) async {
    return await baseRepository.getInstructorMaxGenderAge(
      instructorId: parameter.instructorId,
    );
  }
}

class GetInstructorMaxGenderAgeParameters {
  final int instructorId;

  GetInstructorMaxGenderAgeParameters({required this.instructorId});
}
