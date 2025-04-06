import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/domain/entities/login_entities.dart';
import 'package:eazifly/domain/use_cases/usecases.dart';
import 'package:eazifly/presentation/controller/auth/login/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
//! api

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
          loginLoader = true;
          emit(LoginSuccessState());
          return entities = r;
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

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
