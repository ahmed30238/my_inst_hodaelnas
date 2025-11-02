// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_program_question_entities.dart';

class GetProgramQuestionUsecase
    extends
        BaseUseCase<GetProgramQuestionEntities, GetProgramQuestionParameters> {
  BaseRepository baseRepository;
  GetProgramQuestionUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, GetProgramQuestionEntities>> call({
    required GetProgramQuestionParameters parameter,
  }) async {
    return await baseRepository.getProgramQuestions(
      programId: parameter.programId,
    );
  }
}

class GetProgramQuestionParameters {
  final int programId;

  GetProgramQuestionParameters({required this.programId});
}
