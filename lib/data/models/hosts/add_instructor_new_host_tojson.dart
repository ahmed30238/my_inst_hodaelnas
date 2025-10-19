class AddInstructorNewHostToJson {
  final int instructorId;
  final int meetingHostId;
  final String link;

  AddInstructorNewHostToJson({
    required this.instructorId,
    required this.meetingHostId,
    required this.link,
  });

  Map<String, dynamic> toJson() => {
        "instructor_id": instructorId,
        "meeting_host_id": meetingHostId,
        "link": link
      };
}
