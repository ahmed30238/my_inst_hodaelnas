import '../../../domain/entities/activities/show_activity_system/base_activity_entity.dart';

List<ProgramEntity> parsePrograms(Map<String, dynamic> json) {
  final list = json['programs'] as List<dynamic>? ?? [];
  return list.map((p) {
    final pMap = p as Map<String, dynamic>;
    return ProgramEntity(
      id: pMap['id'] as int,
      name: pMap['name'] as String? ?? '',
    );
  }).toList();
}