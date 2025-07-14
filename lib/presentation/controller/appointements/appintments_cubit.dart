import 'dart:developer';

import 'package:eazifly/core/helper_methods/helper_methods.dart';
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
  
  void getSessionsByDate({String? date}) async {
    emit(GetSessionsLoadingState());
    
    var res = await getMySessionsUsecase.call(
        parameter: GetMySessionsParameters(
      date: date,
    ));
    
    res.fold(
      (l) {
        emit(GetSessionsErrorState(error: l.message));
      },
      (r) {
        getMySessionsEntities = r;
        log("l is => ${r.data?.length}");
        emit(GetSessionsSuccessState());
      },
    );
  }
}