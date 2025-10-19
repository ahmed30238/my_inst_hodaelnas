class AddMeetingSessionContentAfterSessionToJson {
  final String sessionId;
  final String programSessionContentId;

  AddMeetingSessionContentAfterSessionToJson({
    required this.sessionId,
    required this.programSessionContentId,
  });

  Map<String, dynamic> toJson() => {
    "meeting_session_id": sessionId,
    "program_session_content_id": programSessionContentId,
  };
}
