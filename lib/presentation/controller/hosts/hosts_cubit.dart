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
  List<String> links = [];

  // قائمة الـ hosts المختارة
  List<int> selectedHostIds = [];

  void addToLinks() {
    String linkText = linkController.text.trim();
    if (linkText.isNotEmpty) {
      // التحقق من عدم تكرار الرابط
      if (!links.contains(linkText)) {
        links.add(linkText);
        linkController.clear();
        emit(AddToLinksState());
      } else {
        emit(AddInstructorNewHostsErrorState(errorMessage: "هذا الرابط موجود مسبقاً"));
      }
    }
  }

  void removeLink(int index) {
    if (index >= 0 && index < links.length) {
      links.removeAt(index);
      emit(RemoveLinkState());
    }
  }

  void clearLinks() {
    links.clear();
    emit(ClearLinksState());
  }

  // إدارة اختيار الـ hosts
  void toggleHostSelection(int hostId) {
    // التحقق من صحة الـ host ID
    if (hostId <= 0) {
      emit(AddInstructorNewHostsErrorState(errorMessage: "معرف Host غير صحيح"));
      return;
    }

    if (selectedHostIds.contains(hostId)) {
      selectedHostIds.remove(hostId);
    } else {
      selectedHostIds.add(hostId);
    }
    emit(HostSelectionChangedState());
  }

  void clearHostSelection() {
    selectedHostIds.clear();
    emit(HostSelectionClearedState());
  }

  bool isHostSelected(int hostId) {
    return selectedHostIds.contains(hostId);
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
      emit(ShowInstructorProfileErrorState(errorMessage: "يرجى تسجيل الدخول أولاً"));
      return;
    }

    showInstructorProfileLoader = true;
    emit(ShowInstructorProfileLoadingState());

    var res = await showInstructorProfileUseCase.call(
      parameter: ShowInstructorProfileParameters(
        instructorId: instructorId,
      ),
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

  //! Add Instructor New Hosts
  AddInstructorNewHostEntities? addInstructorNewHostEntities;
  AddInstructorNewHostUseCase addInstructorNewHostUseCase;
  bool addInstructorNewHostsLoader = false;

  void addInstructorNewHosts(BuildContext context) async {
    // التحقق الشامل من البيانات
    String? validationError = _validateSubmissionData();
    if (validationError != null) {
      emit(AddInstructorNewHostsErrorState(errorMessage: validationError));
      delightfulToast(message: validationError, context: context);

      return;
    }

    int instructorId = _getValidInstructorId()!; // نعرف أنه صحيح بعد التحقق
    List<int> validHostIds = _getValidHostIds();

    addInstructorNewHostsLoader = true;
    emit(AddInstructorNewHostsLoadingState());

    var res = await addInstructorNewHostUseCase.call(
      parameter: AddInstructorNewHostParameters(
        data: AddInstructorNewHostToJson(
          instructorId: instructorId,
          meetingHostIds: validHostIds,
          links: List<String>.from(links),
        ),
      ),
    );

    res.fold(
          (l) {
        addInstructorNewHostsLoader = false;
        emit(AddInstructorNewHostsErrorState(errorMessage: l.message));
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

  /// الحصول على host IDs صحيحة فقط
  List<int> _getValidHostIds() {
    return selectedHostIds.where((id) => id > 0).toList();
  }

  /// التحقق من صحة جميع البيانات قبل الإرسال
  String? _validateSubmissionData() {
    // التحقق من تسجيل الدخول
    if (_getValidInstructorId() == null) {
      return "يرجى تسجيل الدخول أولاً";
    }

    // التحقق من وجود hosts مختارة
    List<int> validHostIds = _getValidHostIds();
    if (validHostIds.isEmpty) {
      return "يرجى اختيار host واحد صحيح على الأقل";
    }

    // التحقق من وجود روابط
    if (links.isEmpty) {
      return "يرجى إضافة رابط واحد على الأقل";
    }

    // التحقق من صحة الروابط
    for (String link in links) {
      if (!_isValidUrl(link)) {
        return "الرابط '$link' غير صحيح";
      }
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
    selectedHostIds.clear();
    links.clear();
    linkController.clear();
  }

  //! Getters محسنة

  /// عدد الـ hosts المختارة (الصحيحة فقط)
  int get selectedHostsCount => _getValidHostIds().length;

  /// عدد الـ links المضافة
  int get linksCount => links.length;

  /// التحقق من إمكانية إرسال البيانات
  bool get canSubmit {
    return _getValidInstructorId() != null &&
        _getValidHostIds().isNotEmpty &&
        links.isNotEmpty &&
        links.every((link) => _isValidUrl(link));
  }

  /// الحصول على رسالة الحالة الحالية
  String get statusMessage {
    if (_getValidInstructorId() == null) {
      return "يرجى تسجيل الدخول";
    }
    if (_getValidHostIds().isEmpty) {
      return "اختر hosts";
    }
    if (links.isEmpty) {
      return "أضف روابط";
    }
    if (!links.every((link) => _isValidUrl(link))) {
      return "تحقق من الروابط";
    }
    return "جاهز للإرسال";
  }

  //! Debug Methods (للتطوير فقط)

  /// طباعة معلومات التشخيص
  void debugPrintData() {
    log("=== Debug HostsCubit ===");
    log("Instructor ID: ${_getValidInstructorId()}");
    log("Selected Host IDs: ${_getValidHostIds()}");
    log("Links: $links");
    log("Can Submit: $canSubmit");
    log("Status: $statusMessage");
    log("=======================");
  }

  /// الحصول على معلومات التشخيص
  Map<String, dynamic> getDebugInfo() {
    return {
      'instructorId': _getValidInstructorId(),
      'selectedHostIds': _getValidHostIds(),
      'links': links,
      'canSubmit': canSubmit,
      'status': statusMessage,
      'hostsCount': selectedHostsCount,
      'linksCount': linksCount,
    };
  }

  @override
  Future<void> close() {
    linkController.dispose();
    return super.close();
  }
}