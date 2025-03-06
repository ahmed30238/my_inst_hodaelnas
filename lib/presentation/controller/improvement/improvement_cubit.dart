import 'package:eazifly/presentation/controller/improvement/improvement_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImprovementCubit extends Cubit<ImprovementState> {
  ImprovementCubit() : super(ImprovementInitial());
  static ImprovementCubit get(context) => BlocProvider.of(context);
  late TabController controller;
  void initController(TickerProvider vsync) {
    controller = TabController(length: 2, vsync: vsync)
      ..addListener(
        () {
          if (controller.indexIsChanging) {
            emit(TabIndexState());
          }
        },
      );
  }

  int categoryIndex = 0;
  changeCategoryIndex(int index) {
    categoryIndex = index;
    emit(ChangeCategoryIndexState());
  }

  bool checked = false;
  changeCheckBoxVal() {
    checked = !checked;
    emit(CheckBoxValState());
  }
}
