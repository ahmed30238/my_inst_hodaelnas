import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/auth/chane_password_tojson.dart';
import 'package:eazifly/domain/entities/change_password_entities.dart';
import 'package:eazifly/domain/use_cases/change_password_usecase.dart';
import 'package:eazifly/presentation/controller/change_password/change_password_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit({required this.changePasswordUsecase})
    : super(ChangePasswordInitial());
  static ChangePasswordCubit get(context) => BlocProvider.of(context);
  TextEditingController currentPassword = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool confirmPasswordVisibility = true;
  bool newPasswordVisibility = true;
  bool currentPasswordVisibility = true;
  void changeCurrentVisibility() {
    currentPasswordVisibility = !currentPasswordVisibility;
    emit(ChangeCurrentVisibilityState());
  }

  void changeConfirmVisibility() {
    confirmPasswordVisibility = !confirmPasswordVisibility;
    emit(ChangeCurrentVisibilityState());
  }

  void changeNewVisibility() {
    newPasswordVisibility = !newPasswordVisibility;
    emit(ChangeCurrentVisibilityState());
  }

  ChangePasswordEntity? changePasswordEntity;
  ChangePasswordUseCase changePasswordUsecase;
  bool changePasswordoader = false;
  String? validateCurrentPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'يجب إدخال كلمة المرور الحالية';
    }
    return null;
  }

  String? validateNewPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'يجب إدخال كلمة المرور الجديدة';
    }

    if (value.length < 8) {
      return 'يجب أن تحتوي كلمة المرور على 8 أحرف على الأقل';
    }

    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'يجب أن تحتوي على حرف كبير واحد على الأقل';
    }

    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'يجب أن تحتوي على رقم واحد على الأقل';
    }

    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'يجب أن تحتوي على رمز خاص واحد على الأقل';
    }

    return null;
  }

  String? validatePasswordConfirmation(String? value) {
    if (value == null || value.isEmpty) {
      return 'يجب تأكيد كلمة المرور الجديدة';
    }

    if (value != newPassword.text) {
      return 'كلمة المرور غير متطابقة';
    }

    return null;
  }

  bool validateAllFields() {
    final isCurrentValid =
        validateCurrentPassword(currentPassword.text) == null;
    final isNewValid = validateNewPassword(newPassword.text) == null;
    final isConfirmValid =
        validatePasswordConfirmation(confirmPassword.text) == null;

    return isCurrentValid && isNewValid && isConfirmValid;
  }

  Future<void> changePassword(BuildContext context) async {
    if (!formKey.currentState!.validate() || !validateAllFields()) {
      return;
    }

    changePasswordoader = true;
    emit(ChangePasswordLoadingState());

    final result = await changePasswordUsecase.call(
      parameter: ChangePasswordParameters(
        data: ChangePasswordTojson(
          currentPassword: currentPassword.text,
          newPassword: newPassword.text,
          confirmNewPassword: confirmPassword.text,
        ),
      ),
    );

    result.fold(
      (l) {
        changePasswordoader = false;
        delightfulToast(message: l.message, context: context);
        emit(ChangePasswordErrorState(errorMessage: l.message));
      },
      (r) {
        changePasswordEntity = r;
        changePasswordoader = false;
        if (r.status == 422) {
          delightfulToast(message: r.message ?? "خطأ", context: context);
        } else {
          delightfulToast(
            message: r.message ?? "تم التغيير بنجاح",
            context: context,
          );
        }
        emit(ChangePasswordSuccessState());
      },
    );
  }
}
