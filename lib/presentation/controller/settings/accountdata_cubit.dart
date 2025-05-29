import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/data/models/auth/update_profile_tojson.dart';
import 'package:eazifly/domain/entities/update_profile_entities.dart';
import 'package:eazifly/domain/use_cases/update_profile_usecase.dart';
import 'package:eazifly/presentation/controller/settings/accountdata_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

class AccountdataCubit extends Cubit<AccountdataState> {
  AccountdataCubit({
    required this.updateProfileUsecase,
  }) : super(AccountdataInitial()) {
    loginData = LoginDataModel.fromJson(
      jsonDecode(GetStorage().read(StorageEnum.loginModel.name)),
    );
    if (loginData != null) {
      nameArController.text = loginData?.nameAr ?? "no name";
      nameEnController.text = loginData?.nameEn ?? "no name";
      phoneController.text = loginData?.phone ?? "no name";
      whatsAppController.text = loginData?.whatsApp ?? "no name";
      emailController.text = loginData?.phone ?? "no name";
      reasonController.text = "reasons";
      ageController.text = loginData?.age ?? "no age";
      addressController.text = loginData?.address ?? "no address";
    }
  }
  LoginDataModel? loginData;

  static AccountdataCubit get(context) => BlocProvider.of(context);

  TextEditingController nameArController = TextEditingController();
  TextEditingController reasonController = TextEditingController();
  TextEditingController whatsAppController = TextEditingController();
  TextEditingController nameEnController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController image = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  File? profileImage;
  Future<void> pickProfileImageFroGallery() async {
    final response = await pickImageFromGallery();
    if (response != null) {
      profileImage = File(response.path);
    }
    emit(PickImageFromGallerySuccessState());
  }

  UpdateProfileEntity? updateProfileEntity;
  UpdateProfileUsecase updateProfileUsecase;
  bool updateProfileLoader = false;
  Future<void> updateProfile() async {
    updateProfileLoader = true;
    emit(UpdateProfileLoadingState());

    try {
      String? imagePath;

      // إذا كان في صورة جديدة
      if (profileImage != null) {
        final File file = profileImage!;

        if (!await file.exists()) {
          throw Exception('Profile image file does not exist');
        }

        imagePath = file.path;
      }

      final result = await updateProfileUsecase.call(
        parameter: UpdateProfileParameters(
          data: UpdateProfileTojson(
            age: ageController.text,
            whatsApp: whatsAppController.text,
            address: addressController.text,
            email: emailController.text,
            phone: phoneController.text,
            reason: reasonController.text,
            nameEn: nameEnController.text,
            nameAr: nameArController.text,
            image: imagePath, // أرسل المسار كـ String
          ),
        ),
      );

      result.fold(
        (l) {
          updateProfileLoader = false;
          emit(UpdateProfileErrorState(errorMessage: l.message));
        },
        (r) {
          updateProfileLoader = false;
          updateProfileEntity = r;
          emit(UpdateProfileSuccessState());
        },
      );
    } catch (e) {
      updateProfileLoader = false;
      log("Error in updateProfile: $e");
      emit(UpdateProfileErrorState(errorMessage: e.toString()));
    }
  }
}
