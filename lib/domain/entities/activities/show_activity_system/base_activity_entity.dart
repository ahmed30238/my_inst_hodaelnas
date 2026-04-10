abstract class ActivityEntity {
  final int id;
  final String activityType;
  final String folderId;
  final List<ProgramEntity> programs;

  const ActivityEntity({
    required this.id,
    required this.activityType,
    required this.folderId,
    required this.programs,
  });
}

class ProgramEntity {
  final int id;
  final String name;

  const ProgramEntity({required this.id, required this.name});
}