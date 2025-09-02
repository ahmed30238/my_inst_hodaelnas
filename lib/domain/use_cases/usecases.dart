// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/auth/login_tojson.dart';
import 'package:eazifly/domain/entities/login_entities.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:equatable/equatable.dart';

import 'package:eazifly/core/base_usecase/base_usecase.dart';

class LoginUsecase extends BaseUsecase<LoginEntities, LoginParameter> {
  final BaseRepository baseRepository;

  LoginUsecase({required this.baseRepository});


  @override
  Future<Either<Failure, LoginEntities>> call(
      {required LoginParameter parameter}) async {
    return await baseRepository.login(
      data: parameter.data,
    );
  }
}

class LoginParameter extends Equatable {
  final LoginToJson data;

  const LoginParameter({required this.data});

  @override
  List<Object> get props => [data];
}
