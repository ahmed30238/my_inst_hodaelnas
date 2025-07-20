import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/home/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentsCubit extends Cubit<AppintmentsState> {
  AppointmentsCubit({
    required this.getMySessionsUsecase,
  }) : super(AppintmentsInitial());

  static AppointmentsCubit get(context) => BlocProvider.of(context);

  int index = 0;

  final next7Days = getNext7Days();
  final next7DayNames = getNext7DayNames();
  
  void changCalenderIndex(int index) {
    this.index = index;
    emit(ChangeCalIndexState());
  }

  void incrementCalenderIndex() {
    if (index < next7Days.length - 1) {
      index++;
      getSessionsByDate(date: next7Days[index].toString().substring(0, 11));
    }
    emit(IncrementCalIndexState());
  }

  void decrementCalenderIndex() {
    if (index > 0) {
      index--;
      getSessionsByDate(date: next7Days[index].toString().substring(0, 11));
    }
    emit(DecrementCalIndexState());
  }

  GetMySessionsUsecase getMySessionsUsecase;
  GetMySessionsEntity? getMySessionsEntities;
  
// GetMySessionsUsecase getMySessionsUsecase;
GetMySessionsEntity? model;
int currentPage = 1;
bool isLoadingMore = false;
bool hasMoreData = true;
List<GetMySessionsSessionsDatumModel> allSessions = []; // تخزين كل الجلسات

// // في الـ Cubit
// GetMySessionsUsecase getMySessionsUsecase;
// GetMySessionsEntity? model;
// int currentPage = 1;
// bool isLoadingMore = false;
// bool hasMoreData = true;
// List<dynamic> allSessions = []; // تخزين كل الجلسات

// تحميل الجلسات الأولى
void getSessionsByDate({bool isRefresh = false,String? date}) async {
  if (isRefresh) {
    currentPage = 1;
    allSessions.clear();
    hasMoreData = true;
  }
  
  emit(GetSessionsLoadingState());
  
  var res = await getMySessionsUsecase.call(
    parameter: GetMySessionsParameters(
      currentPage: currentPage,
      perPage: 10,
    ),
  );
  
  res.fold(
    (l) {
      emit(GetSessionsErrorState(error: l.message));
    },
    (r) {
      if (isRefresh) {
        allSessions = r.data ?? [];
        model = r; // حفظ أول نموذج
      } else {
        allSessions.addAll(r.data ?? []);
        // تحديث الـ data في النموذج الموجود
        model!.data = allSessions;
      }
      
      // تحديد إذا كان هناك المزيد من البيانات
      hasMoreData = (r.data?.length ?? 0) >= 10;
      
      emit(GetSessionsSuccessState(
        getMySessionsEntities: model!,
        hasMoreData: hasMoreData,
      ));
    },
  );
}

// تحميل المزيد من الجلسات
void loadMoreSessions() async {
  if (isLoadingMore || !hasMoreData) return;
  
  isLoadingMore = true;
  currentPage++;
  
  var res = await getMySessionsUsecase.call(
    parameter: GetMySessionsParameters(
      currentPage: currentPage,
      perPage: 10,
    ),
  );
  
  res.fold(
    (l) {
      currentPage--; // إرجاع الصفحة للرقم السابق
      isLoadingMore = false;
      // يمكن إضافة state للخطأ إذا أردت
    },
    (r) {
      allSessions.addAll(r.data ?? []);
      model!.data = allSessions; // تحديث البيانات مباشرة
      hasMoreData = (r.data?.length ?? 0) >= 10;
      isLoadingMore = false;
      
      emit(GetSessionsSuccessState(
        getMySessionsEntities: model!,
        hasMoreData: hasMoreData,
      ));
    },
  );
}
}