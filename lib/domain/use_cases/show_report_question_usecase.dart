import 'package:dartz/dartz.dart';

import '../../core/base_usecase/base_usecase.dart';
import '../../core/general_failure/failure.dart';
import '../base_repo/repo.dart';
import '../entities/show_report_questions_entity.dart';

class ShowReportQuestionsUsecase
    extends BaseUseCase<ShowReportQuestionsEntity, GetQuizQuestionsParameters> {
  final BaseRepository baseRepository;

  ShowReportQuestionsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, ShowReportQuestionsEntity>> call({
    required GetQuizQuestionsParameters parameter,
  }) async {
    return await baseRepository.showReportQuestions(
      meetingSessionId: parameter.meetingSessionId,
      reportForId: parameter.reportForId,
      reportForType: parameter.reportForType,
      reportMakerId: parameter.reportMakerId,
      reportMakerType: parameter.reportMakerType,
    );
  }
}

class GetQuizQuestionsParameters {
  final int meetingSessionId;
  final int reportForId;
  final String reportForType;
  final int reportMakerId;
  final String reportMakerType;

  GetQuizQuestionsParameters({
    required this.meetingSessionId,
    required this.reportForId,
    required this.reportForType,
    required this.reportMakerId,
    required this.reportMakerType,
  });
}
