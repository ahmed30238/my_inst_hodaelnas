class RateMeetingSessionToJson {
  final int sessionId;
  final double instructorRate;
  final List<int> rateOptionIds;
  final String instructorNote;

  RateMeetingSessionToJson({
    required this.sessionId,
    required this.instructorRate,
    required this.rateOptionIds,
    required this.instructorNote,
  });

  Map<String, dynamic> toJson() => {
    "meeting_session_id": sessionId,
    "rate_option_ids": rateOptionIds,
    "instructor_rate": instructorRate,
    "instructor_note": instructorNote,
  };
}
