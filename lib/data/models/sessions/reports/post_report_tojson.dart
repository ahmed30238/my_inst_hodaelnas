class ReportQuestion {
  final int reportQuestionId;
  final String? answer;
  final int? reportQuestionAnswerId;
  final String? note;

  ReportQuestion({
    this.reportQuestionAnswerId,
    required this.reportQuestionId,
    this.answer,
    this.note,
  });

  Map<String, dynamic> toJson() {
    return {
      'report_question_id': reportQuestionId,
      'report_question_answer_id': reportQuestionAnswerId,
      'answer': answer,
      'note': note,
    };
  }
}

class ReportDataToJson {
  final int programId;
  final int meetingSessionId;
  final int? instructorId; // nullable
  final List<int>? userId; // nullable
  final int? clientId; // nullable
  final String reportMakerType; // user, instructor, client
  final String reportForType; // user, instructor, client
  final List<ReportQuestion> reportQuestion;

  ReportDataToJson({
    required this.programId,
    required this.meetingSessionId,
    this.instructorId,
    this.userId,
    this.clientId,
    required this.reportMakerType,
    required this.reportForType,
    required this.reportQuestion,
  });

  Map<String, dynamic> toJson() {
    return {
      'program_id': programId,
      'meeting_session_id': meetingSessionId,
      'instructor_id': instructorId,
      'user_id[]': userId,
      'client_id': clientId,
      'report_maker_type': reportMakerType,
      'report_for_type': reportForType,
      'report_question': reportQuestion.map((q) => q.toJson()).toList(),
    };
  }
}
