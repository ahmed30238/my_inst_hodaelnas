class CorrectUserAssignmentTojson {
  final String mark;
  final String instructorNote;
  final String instructorVoiceNote;

  CorrectUserAssignmentTojson({
    required this.mark,
    required this.instructorVoiceNote,
    required this.instructorNote,
  });

  Map<String, dynamic> toJson() => {
        "mark": mark,
        "instructor_voice_note": instructorNote,
        "instructor_note": instructorVoiceNote,
      };
}
