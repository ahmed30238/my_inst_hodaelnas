import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/auth/update_profile_tojson.dart';
import 'package:eazifly/domain/entities/update_profile_entities.dart';
import 'package:eazifly/domain/use_cases/update_profile_usecase.dart';
import 'package:eazifly/presentation/controller/settings/accountdata_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import '../../../core/enums/storage_enum.dart';
import '../../../domain/entities/show_instructor_profile_entities.dart';
import '../../../domain/use_cases/show_instructor_profile_usecase.dart';

class AccountDataCubit extends Cubit<AccountdataState> {
  AccountDataCubit({
    required this.updateProfileUsecase,
    required this.showInstructorProfileUseCase,
  }) : super(AccountdataInitial()) {
    if (loginData != null) {
      nameArController.text = loginData?.nameAr ?? "no name";
      nameEnController.text = loginData?.nameEn ?? "no name";
      phoneController.text = loginData?.phone ?? "no name";
      whatsAppController.text = loginData?.whatsApp ?? "no name";
      emailController.text = loginData?.email ?? "no name";
      reasonController.text = "reasons";
      ageController.text = loginData?.age.toString() ?? "no age";
      addressController.text = loginData?.address ?? "no address";
    }
  }

  static AccountDataCubit get(context) => BlocProvider.of(context);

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

  Future<void> updateProfile({required BuildContext context}) async {
    updateProfileLoader = true;
    emit(UpdateProfileLoadingState());

    try {
      String? imagePath;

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
            image: imagePath,
          ),
        ),
      );

      result.fold(
        (l) {
          updateProfileLoader = false;
          delightfulToast(message: l.message, context: context);
          emit(UpdateProfileErrorState(errorMessage: l.message));
        },
        (r) {
          updateProfileLoader = false;
          updateProfileEntity = r;
          _updateChildInCache(loginData?.id ?? 0, r);
          back(context);
          emit(UpdateProfileSuccessState());
        },
      );
    } catch (e) {
      updateProfileLoader = false;
      log("Error in updateProfile: $e");
      emit(UpdateProfileErrorState(errorMessage: e.toString()));
    }
  }

  void _updateChildInCache(int userId, UpdateProfileEntity updatedData) {
    try {
      final storage = GetStorage();
      final cachedLoginData = storage.read(StorageEnum.loginModel.name);

      if (cachedLoginData != null) {
        Map<String, dynamic> loginDataMap = jsonDecode(cachedLoginData);
        if (loginDataMap['id'] == userId) {
          loginDataMap['age'] = ageController.text;
          loginDataMap['whats_app'] = whatsAppController.text;
          loginDataMap["address"] = addressController.text;
          loginDataMap['email'] = emailController.text;
          loginDataMap['phone'] = phoneController.text;
          loginDataMap["reason"] = reasonController.text;
          loginDataMap['name_Ar'] = nameArController.text;
          loginDataMap['name_En'] = nameEnController.text;

          if (profileImage?.path != null) {
            loginDataMap['image'] = profileImage?.path;
          }
        }
        storage.write(StorageEnum.loginModel.name, jsonEncode(loginDataMap));
      }
    } catch (e) {
      log("Error updating child data in cache: $e");
    }
  }

  ShowInstructorProfileEntities? showInstructorProfileEntities;
  ShowInstructorProfileUseCase showInstructorProfileUseCase;
  bool showInstructorProfileLoader = false;

  Future<void> showInstructorProfile() async {
    int? instructorId = loginData?.id;
    if (instructorId == null) {
      emit(
        ShowInstructorProfileErrorState(
          errorMessage: "يرجى تسجيل الدخول أولاً",
        ),
      );
      return;
    }

    showInstructorProfileLoader = true;
    emit(ShowInstructorProfileLoadingState());

    var res = await showInstructorProfileUseCase.call(
      parameter: ShowInstructorProfileParameters(instructorId: instructorId),
    );

    res.fold(
      (l) {
        showInstructorProfileLoader = false;
        emit(ShowInstructorProfileErrorState(errorMessage: l.message));
      },
      (r) {
        showInstructorProfileLoader = false;
        showInstructorProfileEntities = r;
        emit(ShowInstructorProfileSuccessState());
      },
    );
  }

  @override
  Future<void> close() {
    nameArController.dispose();
    reasonController.dispose();
    whatsAppController.dispose();
    nameEnController.dispose();
    phoneController.dispose();
    image.dispose();
    emailController.dispose();
    addressController.dispose();
    ageController.dispose();
    return super.close();
  }
}
