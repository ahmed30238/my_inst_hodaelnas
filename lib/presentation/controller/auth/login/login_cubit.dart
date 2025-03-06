import 'package:eazifly/presentation/controller/auth/login/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  static LoginCubit get(context) => BlocProvider.of(context);
  TextEditingController passwordController = TextEditingController();
  bool isVisible = true;
  void changeVisibility() {
    isVisible = !isVisible;
    print(isVisible);
    emit(ChangePasswordVisibility());
  }
}
