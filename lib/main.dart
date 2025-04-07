import 'package:eazifly/app.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:eazifly/data/models/quiz/post_quiz_model.dart';
import 'package:eazifly/domain/use_cases/post_quiz_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceLocator().init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  await GetStorage.init();
  await TokenUtil.loadTokenToMemory();
  var postQuiz = await PostQuizUsecase(baseRepository: sl()).call(
    parameter: PostQuizParameters(
      data: PostQuizDataToJson(
        programId: 1,
        level: "hard",
        numberOfQuestions: 2,
      ),
    ),
  );
  print(postQuiz);
  runApp(const MyApp());
}
