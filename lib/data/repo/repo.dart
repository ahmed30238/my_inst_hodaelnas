// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:eazifly/core/exceptions/exceptions.dart';

import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/data_source/remote_data_source.dart';
import 'package:eazifly/data/models/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/data/models/login_model.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:eazifly/domain/entities/show_user_profile_entities.dart';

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

  @override
  Future<Either<Failure, GetMyStudentsEntities>> getMyStudents() async {
    final result = await baseRemoteDataSource.getMyStudents();
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, GetProgramEntities>> getPrograms() async {
    final result = await baseRemoteDataSource.getPrograms();
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ShowUserProfileEntities>> showUserProfile(
      {required int userId, required int programId}) async {
    final result = await baseRemoteDataSource.showUserProfile(
      userId: userId,
      programId: programId,
    );
    try {
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.errorMessageModel.statusMessage));
    }
  }
}
