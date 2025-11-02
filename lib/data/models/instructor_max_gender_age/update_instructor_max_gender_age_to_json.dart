class UpdateInstructorMaxGenderAgeToJson {
  final int instructorId;
  final List<AgeRange> female;
  final List<AgeRange> male;

  UpdateInstructorMaxGenderAgeToJson({
    required this.instructorId,
    required this.female,
    required this.male,
  });

  Map<String, dynamic> toJson() => {
    "instructor_id": instructorId,
    "female": female.map((e) => e.toJson()).toList(),
    "male": male.map((e) => e.toJson()).toList(),
  };
}

class AgeRange {
  final String from;
  final String to;

  AgeRange({required this.from, required this.to});

  Map<String, dynamic> toJson() => {"from": from, "to": to};
}
