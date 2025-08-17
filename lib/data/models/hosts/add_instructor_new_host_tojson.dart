class AddInstructorNewHostToJson {
  final int instructorId;
  final List<int> meetingHostIds;
  final List<String> links;

  AddInstructorNewHostToJson({
    required this.instructorId,
    required this.meetingHostIds,
    required this.links,
  });

  Map<String, dynamic> toJson() => {
        "instructor_id": instructorId,
        "meeting_host_ids": meetingHostIds,
        "links": links
      };
}
