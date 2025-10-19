import 'dart:developer';

import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/general_entities/taps_entities/session_list_entities.dart';

class AppointmentsCubit extends Cubit<AppointmentsState> {
  AppointmentsCubit({required this.getMySessionsUseCase})
    : super(AppointmentsInitial());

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

  final ScrollController _sessionByDateScrollController = ScrollController();

  ScrollController get sessionByDateScrollController =>
      _sessionByDateScrollController;

  GetMySessionsUseCase getMySessionsUseCase;
  GeneralSessionsListEntity? getMySessionsEntities;
  bool getMySessionsLoader = false;
  int currentPage = 1;
  final int perPage = 10;
  bool isLoadingMore = false;
  bool hasMoreData = true;

  Future<void> getSessionsByDate({
    required String date,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      currentPage = 1;
      getMySessionsEntities = null;
      hasMoreData = true;
      getMySessionsLoader = true;
      emit(GetSessionsLoadingState());
    } else {
      if (isLoadingMore || !hasMoreData) return;
      isLoadingMore = true;
      emit(GetSessionsLoadMoreState());
    }

    var res = await getMySessionsUseCase.call(
      parameter: GetMySessionsParameters(
        date: date,
        currentPage: currentPage,
        perPage: perPage,
      ),
    );

    res.fold(
      (l) {
        isLoadingMore = false;
        if (isLoadMore) {
          emit(GetSessionsLoadMoreErrorState(errorMessage: l.message));
        } else {
          getMySessionsLoader = false;
          emit(GetSessionsErrorState(error: l.message));
        }
      },
      (r) {
        isLoadingMore = false;

        if (isLoadMore && getMySessionsEntities != null) {
          if (r.data != null && r.data!.isNotEmpty) {
            getMySessionsEntities!.data!.addAll(r.data!);
          }
          if (r.meta != null) {
            getMySessionsEntities!.meta = r.meta;
          }
        } else {
          getMySessionsEntities = r;
        }

        if (r.meta != null) {
          hasMoreData = currentPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreData = (r.data?.length ?? 0) >= perPage;
        }

        currentPage++;

        log("sessions Length: ${getMySessionsEntities?.data?.length}");

        getMySessionsLoader = false;
        emit(GetSessionsSuccessState());
      },
    );
  }

  void loadMoreSessions(String date) {
    if (isLoadingMore || !hasMoreData) {
      return;
    }

    log("📥 Loading more sessions for page: $currentPage");
    getSessionsByDate(date: date, isLoadMore: true);
  }
}
