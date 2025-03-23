import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:eazifly/core/exceptions/exceptions.dart';
import 'package:eazifly/core/network/error_message_model.dart';
import 'package:eazifly/data/models/login_model.dart';

abstract class BaseRemoteDataSource {
  Future<LoginModel> login(String email, String password);
}

class RemoteDataSource extends BaseRemoteDataSource {
  @override
  Future<LoginModel> login(String email, String password) async {
    var response = await Dio().post(
      "https://hossam.mallahsoft.com/api/instructor/login",
      data: {
        "phone": email,
        "password": password,
      },
    );
    log("$response $email $password");
    if (response.statusCode == 200) {
      return LoginModel.fromJson(response.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromjson(
          response.data,
        ),
      );
    }
  }
}
