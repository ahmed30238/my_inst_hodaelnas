class ChangeSessionStatusToJson {
  final int sessionId;

  ChangeSessionStatusToJson({required this.sessionId});

  Map<String, dynamic> toJson() {
    return {'meeting_session_id': sessionId};
  }
}
