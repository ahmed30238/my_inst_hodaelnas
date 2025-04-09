class RequestCancelSessionTojson {
  final int reasonId;
  final int instructorId;
  final int meetingSessionId;

  RequestCancelSessionTojson({
    required this.reasonId,
    required this.instructorId,
    required this.meetingSessionId,
  });

  Map<String, dynamic> toJson() => {
        "reason_id": reasonId,
        "meeting_session_id": meetingSessionId,
        "instructor_id": instructorId,
      };
}
