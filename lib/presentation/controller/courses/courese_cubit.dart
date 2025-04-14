import 'package:eazifly/presentation/controller/courses/courese_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoureseCubit extends Cubit<CoureseState> {
  CoureseCubit() : super(CoureseInitial());
  static CoureseCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  void initController(TickerProvider ticker) {
    controller = TabController(length: 3, vsync: ticker)
      ..addListener(
        () {
          if (controller.indexIsChanging) {
            emit(ChangeTabparState());
            // do something
          }
        },
      );
  }

  void disposeController() {
    controller.dispose();
  }

  var tabs = [
    "المواعيد",
    "الإمتحانات",
    "الإحصائيات",
  ];
  @override
  Future<void> close() {
    disposeController();
    return super.close();
  }
}
