import '../../../domain/entities/activities/show_activity_system/word_wall_entity.dart';
import 'helpers.dart';

class WordWallModel {
  static WordWallEntity fromJson(Map<String, dynamic> json) {
    final raw = _extractNestedData(json, 'word_wall');

    return WordWallEntity(
      id: json['id'] as int? ?? 0,
      folderId: (json['folder_id'] ?? '').toString(),
      programs: parsePrograms(json),
      title: raw['title'] as String? ?? '',
      iframeUrl: raw['iframe_url'] as String? ?? '',
    );
  }

  static Map<String, dynamic> _extractNestedData(
    Map<String, dynamic> json,
    String key,
  ) {
    final value = json[key];
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is List<dynamic> && value.isNotEmpty) {
      final first = value.first;
      if (first is Map<String, dynamic>) {
        return first;
      }
    }
    return {};
  }
}