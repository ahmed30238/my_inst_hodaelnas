import 'dart:convert';

import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/domain/entities/login_entities.dart';
import 'package:eazifly/domain/use_cases/usecases.dart';
import 'package:eazifly/presentation/controller/auth/login/login_state.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.loginUsecase) : super(LoginInitial());
  static LoginCubit get(context) => BlocProvider.of(context);
  TextEditingController passwordController = TextEditingController();
  bool isVisible = true;
  void changeVisibility() {
    isVisible = !isVisible;
    emit(ChangePasswordVisibility());
  }

  LoginUsecase loginUsecase;
  TextEditingController emailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
//! ##################### api ##########################

  bool loginLoader = false;
  LoginEntities? entities;
  void tryToLogin(BuildContext context) async {
    loginLoader = true;
    if (formKey.currentState!.validate()) {
      emit(LoginLoadingState());
      final data = await loginUsecase.call(
        parameter: LoginParameter(
          email: emailController.text,
          password: passwordController.text,
        ),
      );
      data.fold(
        (l) {
          emit(LoginFailedState());
        },
        (r) {
          TokenUtil.saveToken(r.data?.token ?? "");
          GetStorage().write(
            StorageEnum.loginModel.name,
            jsonEncode(r.data),
          );
          HomePageCubit.get(context).updateFcmToken(
              fcmToken: GetStorage().read(StorageEnum.fcmToken.name));
          loginLoader = true;
          entities = r;

          emit(LoginSuccessState());
        },
      );
      Future.delayed(
        Duration.zero,
        () => Navigator.pushNamed(
          context,
          RoutePaths.insertPhoneNumPath,
        ),
      );
    }
  }

  // 01005813001 to login
  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
