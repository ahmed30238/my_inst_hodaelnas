// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:eazifly/core/exceptions/exceptions.dart';

import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/data_source/remote_data_source.dart';
import 'package:eazifly/data/models/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/domain/base_repo/repo.dart';

class Repositroy extends BaseRepository {
  BaseRemoteDataSource baseRemoteDataSource;
  Repositroy({
    required this.baseRemoteDataSource,
  });
  @override
  Future<Either<Failure, LoginModel>> login({
    required String email,
    required String password,
  }) async {
    final result = await baseRemoteDataSource.login(email, password);
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetMySessionsModel>> getMySession() async {
    final result = await baseRemoteDataSource.getMySesions();
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }
}
