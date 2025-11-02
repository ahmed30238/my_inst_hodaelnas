import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../core/general_failure/failure.dart';

class PaginationState<T> {
  T? data;
  bool isLoading;
  int currentPage;
  final int perPage;
  bool hasMoreData;
  bool isLoadingMore;

  PaginationState({
    this.data,
    this.isLoading = false,
    this.currentPage = 1,
    this.perPage = 10,
    this.hasMoreData = true,
    this.isLoadingMore = false,
  });

  void reset() {
    currentPage = 1;
    data = null;
    hasMoreData = true;
    isLoadingMore = false;
    isLoading = false;
  }
}

mixin GenericPaginationMixin<State> on Cubit<State> {
  Future<void> executePagination<DataType, ResponseType>({
    required PaginationState<DataType> paginationState,
    required Future<Either<Failure, ResponseType>> Function({
      required int currentPage,
      required int perPage,
    })
    apiCall,
    required void Function(ResponseType response, DataType? existing) onSuccess,
    required bool Function(ResponseType response) hasMoreChecker,
    required void Function() onLoadingStart,
    required void Function() onLoadMoreStart,
    required void Function(String errorMessage) onError,
    required void Function(String errorMessage) onLoadMoreError,
    required void Function() onSuccessEmit,
    bool isLoadMore = false,
  }) async {
    if (!isLoadMore) {
      paginationState.reset();
      paginationState.isLoading = true;
      onLoadingStart();
    } else {
      if (paginationState.isLoadingMore || !paginationState.hasMoreData) return;
      paginationState.isLoadingMore = true;
      onLoadMoreStart();
    }

    final result = await apiCall(
      currentPage: paginationState.currentPage,
      perPage: paginationState.perPage,
    );

    result.fold(
      (failure) {
        paginationState.isLoadingMore = false;
        if (isLoadMore) {
          onLoadMoreError(failure.message);
        } else {
          paginationState.isLoading = false;
          onError(failure.message);
        }
      },
      (response) {
        paginationState.isLoadingMore = false;

        onSuccess(response, paginationState.data);

        paginationState.hasMoreData = hasMoreChecker(response);

        paginationState.currentPage++;

        log(
          "Current Page: ${paginationState.currentPage}, Has More: ${paginationState.hasMoreData}",
        );

        paginationState.isLoading = false;
        onSuccessEmit();
      },
    );
  }

  void executeLoadMore<DataType, ResponseType>({
    required PaginationState<DataType> paginationState,
    required Future<void> Function({bool isLoadMore}) loadFunction,
  }) {
    if (paginationState.isLoadingMore || !paginationState.hasMoreData) {
      return;
    }
    log("Loading more - Page: ${paginationState.currentPage}");
    loadFunction(isLoadMore: true);
  }
}

bool hasMoreFromMeta(dynamic meta, int currentPage) {
  if (meta == null) return false;
  final lastPage = meta.lastPage ?? 1;
  return currentPage < lastPage;
}

bool hasMoreFromDataLength(List<dynamic>? data, int perPage) {
  return (data?.length ?? 0) >= perPage;
}
