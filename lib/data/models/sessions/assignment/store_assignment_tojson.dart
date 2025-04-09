class PostSessionAssignmentTojson {
  final String deadline;
  final int meetingSessionId;
  final String textAr;
  final String titleAr;
  final String textEn;
  final String titleEn;

  PostSessionAssignmentTojson({
    required this.deadline,
    required this.meetingSessionId,
    required this.textAr,
    required this.textEn,
    required this.titleAr,
    required this.titleEn,
  });
  Map<String, dynamic> tojson() => {
        "deadline": deadline,
        "meeting_session_id": meetingSessionId,
        "ar": {
          "title": titleAr,
          "text": textAr,
        },
        "en": {
          "title": titleEn,
          "text": titleEn,
        }
      };
}
