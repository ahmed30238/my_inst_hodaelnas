import '../../../domain/entities/activities/show_activity_system/flash_card_entity.dart';
import 'helpers.dart';


class FlashCardModel {
  static FlashCardEntity fromJson(Map<String, dynamic> json) {
    final raw = (json['flash_card'] as List<dynamic>? ?? []);
    final card = raw.isNotEmpty
        ? raw.first as Map<String, dynamic>
        : <String, dynamic>{};

    final rawQuestions = card['questions'] as List<dynamic>? ?? [];

    return FlashCardEntity(
      id: json['id'] as int,
      folderId: json['folder_id'].toString(),
      programs: parsePrograms(json),
      title: card['title'] as String? ?? '',
      questions: rawQuestions.map((q) {
        final qMap = q as Map<String, dynamic>;
        return FlashCardQuestion(
          id: qMap['id'] as int,
          question: qMap['question'] as String? ?? '',
          answer: qMap['answer'] as String? ?? '',
        );
      }).toList(),
    );
  }
}