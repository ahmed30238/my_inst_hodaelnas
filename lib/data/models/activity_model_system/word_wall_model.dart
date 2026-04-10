import '../../../domain/entities/activities/show_activity_system/word_wall_entity.dart';
import 'helpers.dart';

class WordWallModel {
  static WordWallEntity fromJson(Map<String, dynamic> json) {
    final raw = (json['word_wall'] as List<dynamic>? ?? []);
    final wall = raw.isNotEmpty
        ? raw.first as Map<String, dynamic>
        : <String, dynamic>{};

    return WordWallEntity(
      id: json['id'] as int,
      folderId: json['folder_id'].toString(),
      programs: parsePrograms(json),
      title: wall['title'] as String? ?? '',
      iframeUrl: wall['iframe_url'] as String? ?? '',
    );
  }
}