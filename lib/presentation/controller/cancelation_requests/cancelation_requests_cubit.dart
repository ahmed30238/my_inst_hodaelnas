import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/domain/entities/get_cancelation_requests_entities.dart';
import 'package:eazifly/domain/use_cases/get_cancelation_requests_usecase.dart';
import 'package:eazifly/presentation/controller/cancelation_requests/cancelation_requests_state.dart';
import 'package:eazifly/presentation/view/cancelation_requests/widgets/approved_requests_body.dart';
import 'package:eazifly/presentation/view/cancelation_requests/widgets/declined_requests_body.dart';
import 'package:eazifly/presentation/view/cancelation_requests/widgets/pending_requests_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CancelationRequestsCubit extends Cubit<CancelationRequestsState> {
  CancelationRequestsCubit({
    required this.getCancelationRequestsUsecase,
  }) : super(CancelationRequestsInitial());
  List<String> tabs = [
    "قيد المراجعة",
    "تم الموافقة عليها",
    "تم رفضها",
  ];

  List<Widget> bodies = [
    const PendingRequestsBody(),
    const ApprovedRequestsBody(),
    const DeclinedRequestsBody(),
  ];
  TabController? tabController;
  intitTabController(TickerProvider vsync) {
    tabController = TabController(length: tabs.length, vsync: vsync)
      ..addListener(
        () {
          if (tabController!.indexIsChanging) {
            emit(ChangeTapbarState());
          }
        },
      );
  }

  GetCancelationRequestsEntity? getCancelationRequestsEntity;
  List<CancelationRequestDatumEntity> approvedCancelledSessions = [];
  List<CancelationRequestDatumEntity> declindedCancelledSessions = [];
  List<CancelationRequestDatumEntity> pendingCancelledSessions = [];
  GetCancelationRequestsUsecase getCancelationRequestsUsecase;
  bool getCancelationRequestsLoader = false;
  Future<void> getCancelationRequests() async {
    getCancelationRequestsLoader = true;
    emit(GetCancelationRequestsLoadingState());

    final result =
        await getCancelationRequestsUsecase.call(parameter: NoParameter());

    result.fold(
      (failure) {
        getCancelationRequestsLoader = false;
        emit(GetCancelationRequestsErrorState(failure.message));
      },
      (data) {
        getCancelationRequestsLoader = false;
        getCancelationRequestsEntity = data;
        approvedCancelledSessions.addAll(
          data.data
                  ?.where(
                    (element) => element.status == "approved",
                  )
                  .toList() ??
              [],
        );
        log("approved length${approvedCancelledSessions.length}");
        declindedCancelledSessions.addAll(
          data.data
                  ?.where(
                    (element) => element.status == "canceled",
                  )
                  .toList() ??
              [],
        );
        pendingCancelledSessions.addAll(
          data.data
                  ?.where(
                    (element) => element.status == "pending",
                  )
                  .toList() ??
              [],
        );
        log("pending length${pendingCancelledSessions.length}");
        log("all length${data.data?.length}");

        emit(GetCancelationRequestsSuccessState());
      },
    );
  }
}
