import 'package:eazifly/presentation/controller/cancelation_requests/cancelation_requests_state.dart';
import 'package:eazifly/presentation/view/cancelation_requests/widgets/approved_requests_body.dart';
import 'package:eazifly/presentation/view/cancelation_requests/widgets/declined_requests_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CancelationRequestsCubit extends Cubit<CancelationRequestsState> {
  CancelationRequestsCubit() : super(CancelationRequestsInitial());
  List<String> tabs = [
    "تم الموافقة عليها",
    "تم رفضها",
  ];

  List<Widget> bodies = [
    ApprovedRequestsBody(),
    DeclinedRequestsBody(),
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
}
