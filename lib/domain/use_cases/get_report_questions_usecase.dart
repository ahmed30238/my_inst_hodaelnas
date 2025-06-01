import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_report_questions_entities.dart';

class GetReportQuestionsUsecase
    extends BaseUsecase<GetReportQuestionsEntity, NoParameter> {
  final BaseRepository baseRepository;

  GetReportQuestionsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetReportQuestionsEntity>> call(
      {required NoParameter parameter}) async {
    return await baseRepository.getReportQuestions();
  }
}
