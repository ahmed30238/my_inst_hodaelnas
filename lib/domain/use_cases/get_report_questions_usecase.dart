import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_report_questions_entities.dart';

class GetReportQuestionsUseCase
    extends BaseUseCase<GetReportQuestionsEntity, GetReportQuestionsParameter> {
  final BaseRepository baseRepository;

  GetReportQuestionsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetReportQuestionsEntity>> call({
    required GetReportQuestionsParameter parameter,
  }) async {
    return await baseRepository.getReportQuestions(
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
      programId: parameter.programId,
    );
  }
}

class GetReportQuestionsParameter {
  final int currentPage;
  final int perPage;
  final int programId;

  GetReportQuestionsParameter({
    required this.currentPage,
    required this.perPage,
    required this.programId,
  });
}
