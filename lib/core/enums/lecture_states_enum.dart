import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/routes/router.dart';

enum LectureStatesEnum {
  pending(requestValue: "pending"),
  started(requestValue: "started"),
  ended(requestValue: "ended"),
  finished(requestValue: "finished"),
  missed(requestValue: "missed"),
  canceled(requestValue: "cancelled");

  final String requestValue;

  const LectureStatesEnum({required this.requestValue});

  String localizedTitle() {
    var lang = navKey.currentContext?.loc!;
    if (lang == null) return requestValue;

    switch (this) {
      case LectureStatesEnum.pending:
        return lang.pending;
      case LectureStatesEnum.started:
        return lang.started;
      case LectureStatesEnum.ended:
        return lang.ended;
      case LectureStatesEnum.finished:
        return lang.finished;
      case LectureStatesEnum.missed:
        return lang.missed;
      case LectureStatesEnum.canceled:
        return lang.canceled;
    }
  }
}
