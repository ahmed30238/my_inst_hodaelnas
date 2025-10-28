import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/session_list_entities.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';

mixin GetSessionsMixin<T> on Cubit<T> {
  GetMySessionsUseCase get getMySessionsUseCase;
  GeneralSessionsListEntity? getMySessionsEntities;
  bool getMySessionsLoader = false;
  int currentPage = 1;
  int get perPage => 10;
  bool isLoadingMore = false;
  bool hasMoreData = true;

  Future<void> fetchSessions({
    required String date,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      resetPagination();
      emitLoadingState();
    } else {
      if (isLoadingMore || !hasMoreData) return;
      isLoadingMore = true;
      emitLoadMoreState();
    }

    var res = await getMySessionsUseCase.call(
      parameter: GetMySessionsParameters(
        currentPage: currentPage,
        perPage: perPage,
        date: date,
      ),
    );

    res.fold(
          (failure) {
        isLoadingMore = false;
        if (isLoadMore) {
          emitLoadMoreErrorState(failure.message);
        } else {
          getMySessionsLoader = false;
          emitErrorState(failure.message);
        }
      },
          (data) {
        isLoadingMore = false;
        if (isLoadMore && getMySessionsEntities != null) {
          if (data.data != null && data.data!.isNotEmpty) {
            getMySessionsEntities!.data!.addAll(data.data!);
          }
          if (data.meta != null) {
            getMySessionsEntities!.meta = data.meta;
          }
        } else {
          getMySessionsEntities = data;
        }

        if (data.meta != null) {
          hasMoreData = currentPage < (data.meta!.lastPage ?? 1);
        } else {
          hasMoreData = (data.data?.length ?? 0) >= perPage;
        }

        currentPage++;
        log("sessions Length: ${getMySessionsEntities?.data?.length}");
        getMySessionsLoader = false;
        emitSuccessState();
      },
    );
  }

  void loadMoreSessions({String? date}) {
    if (isLoadingMore || !hasMoreData) return;
    log("📥 Loading more sessions for page: $currentPage");
    fetchSessions(date: date?? getDefaultDate(), isLoadMore: true);
  }

  String getDefaultDate() => formatDateToYearMonthDay(DateTime.now());

  void resetPagination() {
    currentPage = 1;
    getMySessionsEntities = null;
    hasMoreData = true;
    isLoadingMore = false;
    getMySessionsLoader = false;
  }

  void emitLoadingState();
  void emitLoadMoreState();
  void emitErrorState(String errorMessage);
  void emitLoadMoreErrorState(String errorMessage);
  void emitSuccessState();
}