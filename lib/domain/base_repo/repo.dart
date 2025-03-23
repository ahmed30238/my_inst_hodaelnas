import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/data/models/login_model.dart';

abstract class BaseRepository {
  Future<Either<Failure, LoginModel>> login({
    required String email,
    required String password,
  });
  Future<Either<Failure, GetMySessionsModel>> getMySession();
}
