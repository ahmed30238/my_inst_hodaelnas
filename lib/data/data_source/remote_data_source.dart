import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:eazifly/core/exceptions/exceptions.dart';
import 'package:eazifly/core/network/error_message_model.dart';
import 'package:eazifly/data/models/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/data/models/login_model.dart';

abstract class BaseRemoteDataSource {
  Future<LoginModel> login(String email, String password);
  Future<GetMySessionsModel> getMySesions();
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

  @override
  Future<GetMySessionsModel> getMySesions() async {
    var response = await Dio().get(
      "https://hossam.mallahsoft.com/api/instructor/my-sessions",
      options: Options(
        headers: {
          "Authorization":
              "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2hvc3NhbS5tYWxsYWhzb2Z0LmNvbS9hcGkvaW5zdHJ1Y3Rvci9sb2dpbiIsImlhdCI6MTc0MjM0MDAwOSwiZXhwIjoxNzQ0OTMyMDA5LCJuYmYiOjE3NDIzNDAwMDksImp0aSI6IlV6elpsbEhOR3pZc1V0d2EiLCJzdWIiOiIyIiwicHJ2IjoiMzc1ZmZjZTRkN2FlZDQ2ZDIwZjRmZDdjMGVkYTY1NTM4MDI2MmRiNCJ9.aIpEjXx2-xtzlRNN2CwmHlwwu_2LY6rmovF_xFH123M",
        },
      ),
    );
    if (response.statusCode == 200) {
      log("${response.data}");
      return GetMySessionsModel.fromJson(response.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromjson(
          response.data,
        ),
      );
    }
  }
}
