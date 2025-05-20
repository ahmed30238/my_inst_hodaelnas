import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_cubit.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/layout/layout_state.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/layout/appointment/appointments_view.dart';
import 'package:eazifly/presentation/view/layout/our_community/our_community_view.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/test_delivery.dart';
import 'package:eazifly/presentation/view/layout/widgets/bottom_nav_br_model.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LayoutCubit extends Cubit<LayoutState> {
  LayoutCubit() : super(LayoutInitial());
  static LayoutCubit get(context) => BlocProvider.of(context);

  int tapCounter = 0;
  int index = 0;
  void changeIndex(int inx) {
    index = inx;
    // incrementTapCounter();
    emit(ChangeIndexState());
  }

  void incrementTapCounter() {
    print(tapCounter);
    tapCounter++;
    emit(IncrementTapCounterState());
  }

  List<Widget> screens = [
    const HomePage(),
    BlocProvider(
      create: (context) => TestsAndDeliveryCubit(
        getAssignmentDetailsUsecase: sl(),
        getUserAssignmentUsecase: sl(),
        getHomeQuizzesUsecase: sl(),
        getQuizUsecase: sl(),
      ),
      child: const TestAndDelivery(),
    ),
    MultiBlocProvider(providers: [
      BlocProvider(
        create: (context) => TestsAndDeliveryCubit(
          getAssignmentDetailsUsecase: sl(),
          getUserAssignmentUsecase: sl(),
          getHomeQuizzesUsecase: sl(),
          getQuizUsecase: sl(),
        ),
      ),
      BlocProvider(
        create: (context) => ChatsCubit(
          getMessagesUsecase: sl(),
          getMyStudentsUsecase: sl(),
          sendMessagesUsecase: sl(),
          getOldChatsUsecase: sl(),
        ),
      ),
    ], child: const OurCommunity()),
    BlocProvider(
      create: (context) => AppointmentsCubit(
        getMySessionsUsecase: sl(),
      ),
      child: const AppointmentView(),
    )
  ];
  var bottomNavigationBarItem = [
    BottomNavBarItemModel(
      icon: MyImages.unFilledHome,
      label: "الرئيسة",
    ),
    BottomNavBarItemModel(
      icon: MyImages.bookTest,
      label: "الإختبارات",
    ),
    BottomNavBarItemModel(
      icon: MyImages.community,
      label: "مجتمعنا",
    ),
    BottomNavBarItemModel(
      icon: MyImages.calender,
      label: "المواعيد",
    ),
  ];
}
