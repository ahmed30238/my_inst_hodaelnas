import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/hosts/add_instructor_new_host_tojson.dart';
import 'package:eazifly/domain/entities/add_instructor_new_host_entities.dart';
import 'package:eazifly/domain/entities/show_all_hosts_entities.dart';
import 'package:eazifly/domain/use_cases/add_instructor_new_host_usecase.dart';
import 'package:eazifly/domain/use_cases/show_all_hosts_usecase.dart';
import 'package:eazifly/domain/use_cases/show_instructor_profile_usecase.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_state.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/show_instructor_profile_entities.dart';

class HostsCubit extends Cubit<HostsState> {
  HostsCubit({
    required this.showAllHostsUseCase,
    required this.showInstructorProfileUseCase,
    required this.addInstructorNewHostUseCase,
  }) : super(HostsInitial());

  //! UI Controllers
  final TextEditingController linkController = TextEditingController();

  // تغيير من قائمة إلى متغير واحد للرابط
  String? selectedLink;

  // تغيير من قائمة إلى متغير واحد للـ host ID
  int? selectedHostId;

  void addLink() {
    String linkText = linkController.text.trim();
    if (linkText.isNotEmpty) {
      if (_isValidUrl(linkText)) {
        selectedLink = linkText;
        linkController.clear();
        emit(AddToLinksState());
      } else {
        emit(AddInstructorNewHostsErrorState(errorMessage: "الرابط غير صحيح"));
      }
    }
  }

  void clearLink() {
    selectedLink = null;
    linkController.clear();
    emit(ClearLinksState());
  }

  // إدارة اختيار الـ host (عنصر واحد فقط)
  void selectHost(int hostId) {
    // التحقق من صحة الـ host ID
    if (hostId <= 0) {
      emit(AddInstructorNewHostsErrorState(errorMessage: "معرف Host غير صحيح"));
      return;
    }

    // إذا تم اختيار نفس الـ host، قم بإلغاء الاختيار
    if (selectedHostId == hostId) {
      selectedHostId = null;
    } else {
      selectedHostId = hostId;
    }
    emit(HostSelectionChangedState());
  }

  void clearHostSelection() {
    selectedHostId = null;
    emit(HostSelectionClearedState());
  }

  bool isHostSelected(int hostId) {
    return selectedHostId == hostId;
  }

  //! Show All Hosts
  ShowAllHostsEntities? showAllHostsEntities;
  ShowAllHostsUseCase showAllHostsUseCase;
  bool showAllHostsLoader = false;

  void showAllHosts() async {
    showAllHostsLoader = true;
    emit(ShowAllHostsLoadingState());

    var res = await showAllHostsUseCase.call(parameter: NoParameter());

    res.fold(
      (l) {
        showAllHostsLoader = false;
        emit(ShowAllHostsErrorState(errorMessage: l.message));
      },
      (r) {
        showAllHostsLoader = false;
        showAllHostsEntities = r;
        emit(ShowAllHostsSuccessState());
      },
    );
  }

  //! Show Instructor Profile
  ShowInstructorProfileEntities? showInstructorProfileEntities;
  ShowInstructorProfileUseCase showInstructorProfileUseCase;
  bool showInstructorProfileLoader = false;

  void showInstructorProfile() async {
    // التحقق من صحة instructor ID
    int? instructorId = _getValidInstructorId();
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

  //! Add Instructor New Host
  AddInstructorNewHostEntities? addInstructorNewHostEntities;
  AddInstructorNewHostUseCase addInstructorNewHostUseCase;
  bool addInstructorNewHostsLoader = false;

  void addInstructorNewHost(BuildContext context) async {
    String? validationError = _validateSubmissionData();
    if (validationError != null) {
      emit(AddInstructorNewHostsErrorState(errorMessage: validationError));
      delightfulToast(message: validationError, context: context);
      return;
    }

    int instructorId = _getValidInstructorId()!;

    addInstructorNewHostsLoader = true;
    emit(AddInstructorNewHostsLoadingState());

    var res = await addInstructorNewHostUseCase.call(
      parameter: AddInstructorNewHostParameters(
        data: AddInstructorNewHostToJson(
          instructorId: instructorId,
          meetingHostId: selectedHostId!,
          link: selectedLink!,
        ),
      ),
    );

    res.fold(
      (l) {
        addInstructorNewHostsLoader = false;
        emit(AddInstructorNewHostsErrorState(errorMessage: l.message));
        delightfulToast(message: l.message, context: context);
      },
      (r) {
        addInstructorNewHostsLoader = false;
        addInstructorNewHostEntities = r;

        // تنظيف البيانات بعد النجاح
        _clearAllData();

        emit(AddInstructorNewHostsSuccessState());
      },
    );
  }

  //! Helper Methods للتحقق من صحة البيانات

  /// الحصول على instructor ID صحيح
  int? _getValidInstructorId() {
    if (loginData?.id != null && loginData!.id! > 0) {
      return loginData!.id!;
    }
    return null;
  }

  /// التحقق من صحة جميع البيانات قبل الإرسال
  String? _validateSubmissionData() {
    // التحقق من تسجيل الدخول
    if (_getValidInstructorId() == null) {
      return "يرجى تسجيل الدخول أولاً";
    }

    // التحقق من وجود host مختار
    if (selectedHostId == null || selectedHostId! <= 0) {
      return "يرجى اختيار host صحيح";
    }

    // التحقق من وجود رابط
    if (selectedLink == null || selectedLink!.trim().isEmpty) {
      return "يرجى إضافة رابط";
    }

    // التحقق من صحة الرابط
    if (!_isValidUrl(selectedLink!)) {
      return "الرابط '$selectedLink' غير صحيح";
    }

    return null; // كل شيء صحيح
  }

  /// التحقق من صحة الرابط
  bool _isValidUrl(String url) {
    if (url.trim().isEmpty) return false;

    try {
      Uri uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  /// مسح جميع البيانات
  void _clearAllData() {
    selectedHostId = null;
    selectedLink = null;
    linkController.clear();
  }

  //! Getters محسنة

  /// التحقق من وجود host مختار
  bool get hasSelectedHost => selectedHostId != null && selectedHostId! > 0;

  /// التحقق من وجود رابط مضاف
  bool get hasSelectedLink => selectedLink != null && selectedLink!.isNotEmpty;

  /// التحقق من إمكانية إرسال البيانات
  bool get canSubmit {
    return _getValidInstructorId() != null &&
        hasSelectedHost &&
        hasSelectedLink &&
        _isValidUrl(selectedLink!);
  }

  /// الحصول على رسالة الحالة الحالية
  String get statusMessage {
    if (_getValidInstructorId() == null) {
      return "يرجى تسجيل الدخول";
    }
    if (!hasSelectedHost) {
      return "اختر host";
    }
    if (!hasSelectedLink) {
      return "أضف رابط";
    }
    if (!_isValidUrl(selectedLink!)) {
      return "تحقق من الرابط";
    }
    return "جاهز للإرسال";
  }

  /// الحصول على اسم الـ host المختار
  String? get selectedHostName {
    if (selectedHostId == null || showAllHostsEntities?.data == null) {
      return null;
    }

    try {
      final host = showAllHostsEntities!.data!.firstWhere(
        (host) => host.id == selectedHostId,
      );
      return host.title;
    } catch (e) {
      return "Unknown Host";
    }
  }

  //! Debug Methods (للتطوير فقط)

  /// طباعة معلومات التشخيص
  void debugPrintData() {
    log("=== Debug HostsCubit ===");
    log("Instructor ID: ${_getValidInstructorId()}");
    log("Selected Host ID: $selectedHostId");
    log("Selected Host Name: $selectedHostName");
    log("Selected Link: $selectedLink");
    log("Can Submit: $canSubmit");
    log("Status: $statusMessage");
    log("=======================");
  }

  /// الحصول على معلومات التشخيص
  Map<String, dynamic> getDebugInfo() {
    return {
      'instructorId': _getValidInstructorId(),
      'selectedHostId': selectedHostId,
      'selectedHostName': selectedHostName,
      'selectedLink': selectedLink,
      'canSubmit': canSubmit,
      'status': statusMessage,
      'hasSelectedHost': hasSelectedHost,
      'hasSelectedLink': hasSelectedLink,
    };
  }

  @override
  Future<void> close() {
    linkController.dispose();
    return super.close();
  }
}
