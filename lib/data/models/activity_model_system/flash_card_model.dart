import '../../../domain/entities/activities/show_activity_system/flash_card_entity.dart';
import 'helpers.dart';

class FlashCardModel {
  static FlashCardEntity fromJson(Map<String, dynamic> json) {
    final raw = _extractNestedList(json, 'flash_card');
    final card = raw.isNotEmpty ? raw.first : <String, dynamic>{};

    final rawQuestions = card['questions'] as List<dynamic>? ?? [];

    return FlashCardEntity(
      id: json['id'] as int? ?? 0,
      folderId: (json['folder_id'] ?? '').toString(),
      programs: parsePrograms(json),
      title: card['title'] as String? ?? '',
      questions: rawQuestions.map((q) {
        final qMap = q as Map<String, dynamic>;
        return FlashCardQuestion(
          id: qMap['id'] as int? ?? 0,
          question: qMap['question'] as String? ?? '',
          answer: qMap['answer'] as String? ?? '',
        );
      }).toList(),
    );
  }

  static List<Map<String, dynamic>> _extractNestedList(
    Map<String, dynamic> json,
    String key,
  ) {
    final value = json[key];
    if (value is List<dynamic>) {
      return value.cast<Map<String, dynamic>>();
    }
    return [];
  }
}