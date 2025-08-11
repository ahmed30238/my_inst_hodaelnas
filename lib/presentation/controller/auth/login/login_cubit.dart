import 'dart:convert';

import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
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

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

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
          loginLoader = false;
          emit(LoginFailedState());
          return;
        },
        (r) async {
          if (r.data != null) {
            await TokenUtil.saveToken(r.data?.token ?? "");
            await GetStorage().write(
              StorageEnum.loginModel.name,
              jsonEncode(r.data),
            );
            await HomePageCubit.get(context).updateFcmToken(
              fcmToken: GetStorage().read(
                StorageEnum.fcmToken.name,
              ),
            );
            loginLoader = false;
            entities = r;
            emit(LoginSuccessState());
            delightfulToast(message: r.message ?? "", context: context);
            Future.delayed(
              Duration.zero,
              () => Navigator.pushNamedAndRemoveUntil(
                context,
                RoutePaths.layoutPath,
                (route) => false,
              ),
            );
          } else {
            loginLoader = false;
            emit(LoginFailedState());
            delightfulToast(
              message: r.message ?? "",
              context: context,
              toastColor: MainColors.onError,
            );
          }
        },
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
