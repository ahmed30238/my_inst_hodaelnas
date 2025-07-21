import 'dart:developer';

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
  // GetMySessionsEntity? model;
  int currentPage = 1;
  bool isLoadingMore = false;
  bool hasMoreData = true;
  List<GetMySessionsSessionsDatumModel> allSessions = []; // تخزين كل الجلسات

  // GetMySessionsUsecase getMySessionsUsecase;
  // GetMySessionsEntity? model;

  // int currentPage = 1;
  final int perPage = 10;
  // List<GetMySessionsSessionsDatumModel> allSessions = [];
  // bool hasMoreData = true;
  // bool isLoadingMore = false;

  Future<void> getSessionsByDate({
    required String date,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      emit(GetSessionsLoadingState());
      currentPage = 1;
      allSessions.clear();
      hasMoreData = true;
    } else {
      if (isLoadingMore || !hasMoreData) return;
      isLoadingMore = true;
      emit(GetSessionsLoadMoreState());
    }

    var res = await getMySessionsUsecase.call(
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
          emit(GetSessionsErrorState(error: l.message));
        }
      },
      (r) {
        // model = r;
        getMySessionsEntities = r;
        isLoadingMore = false;

        if (r.data != null) {
          if (isLoadMore) {
            allSessions.addAll(r.data!);
          } else {
            allSessions = List.from(r.data!);
          }
        }

        if (r.meta != null) {
          hasMoreData = currentPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreData = (r.data?.length ?? 0) >= perPage;
        }

        currentPage++;

        final updatedEntity = GetMySessionsEntity(
          data: allSessions,
          meta: r.meta,
        );
        log("length is ${allSessions.length}");
        emit(GetSessionsSuccessState(getMySessionsEntities: updatedEntity));
      },
    );
  }

  void loadMoreSessions(String date) {
    if (hasMoreData && !isLoadingMore) {
      getSessionsByDate(date: date, isLoadMore: true);
    }
  }
}
