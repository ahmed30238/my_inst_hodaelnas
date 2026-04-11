import 'package:eazifly/domain/entities/show_report_questions_entity.dart';

abstract class ReportQuestionsProvider {
  bool get getReportQuestionsLoader;

  ShowReportQuestionsEntity? get reportQuestionsEntity;

  Future<void> getReportQuestions({
    required int meetingSessionId,
    required int reportForId,
    required String reportForType,
    required int reportMakerId,
    required String reportMakerType,
  });
}