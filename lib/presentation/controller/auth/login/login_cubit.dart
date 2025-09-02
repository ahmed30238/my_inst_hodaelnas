import 'dart:convert';

import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/data/models/auth/login_tojson.dart';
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
  TextEditingController phoneController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  //! ##################### api ##########################

  bool loginLoader = false;
  LoginEntities? entities;

  Future<void> tryToLogin(BuildContext context) async {
    if (loginLoader) return;

    try {
      loginLoader = true;
      emit(LoginLoadingState());

      // إنشاء بيانات تسجيل الدخول
      final loginData = LoginToJson(
        phone: phoneController.text.trim().isEmpty
            ? null
            : phoneController.text.trim(),
        email: emailController.text.trim().isEmpty
            ? null
            : emailController.text.trim(),
        userName: userNameController.text.trim().isEmpty
            ? null
            : userNameController.text.trim(),
        password: passwordController.text,
      );

      // التحقق من وجود بيانات أساسية فقط
      if (!loginData.isValid) {
        loginLoader = false;
        emit(LoginFailedState());
        delightfulToast(
          message: "يجب إدخال رقم الهاتف أو الإيميل أو اسم المستخدم",
          context: context,
          toastColor: MainColors.onError,
        );
        return;
      }

      if (formKey.currentState!.validate()) {
        final data = await loginUsecase.call(
          parameter: LoginParameter(data: loginData),
        );

        data.fold(
          (l) {
            loginLoader = false;
            emit(LoginFailedState());
          },
          (r) async {
            if (r.data != null) {
              await TokenUtil.saveToken(r.data?.token ?? "");
              await GetStorage().write(
                StorageEnum.loginModel.name,
                jsonEncode(r.data),
              );
              await HomePageCubit.get(context).updateFcmToken(
                fcmToken: GetStorage().read(StorageEnum.fcmToken.name),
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
      } else {
        loginLoader = false;
        emit(LoginFailedState());
      }
    } catch (e) {
      loginLoader = false;
      emit(LoginFailedState());
      delightfulToast(
        message: "حدث خطأ غير متوقع",
        context: context,
        toastColor: MainColors.onError,
      );
    }
  }

  // 01005813001 to login
  @override
  Future<void> close() {
    emailController.dispose();
    phoneController.dispose();
    userNameController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
