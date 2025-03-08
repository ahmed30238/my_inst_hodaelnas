import 'package:eazifly/presentation/controller/improvement/improvement_state.dart';
import 'package:eazifly/presentation/view/improvement/widget/checked_box_teacher_program_container.dart';
import 'package:eazifly/presentation/view/improvement/widget/peer_support_view.dart';
import 'package:eazifly/presentation/view/improvement/widget/supervision_reports.dart';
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

  int searchCategoryIndex = 0;
  changeSearchCategoryIndex(int index) {
    searchCategoryIndex = index;
    emit(ChangeCategoryIndexState());
  }

  List<bool> checked = [];
  bool isAllChecked = false;

  void changeAllCheckedValue() {
    isAllChecked = !isAllChecked;
    emit(ChangeIsAllCheckedState());
  }

  var checkedBoxList = const [
    CheckedBoxTeacherProgramContainer(
      index: 0,
    ),
    CheckedBoxTeacherProgramContainer(
      index: 1,
    ),
    CheckedBoxTeacherProgramContainer(
      index: 2,
    ),
  ];
  changeCheckBoxVal(int btnNum) {
    checked[btnNum] = !checked[btnNum];
    emit(CheckBoxValState());
  }

  var improvmentBodies = [
  const SupervisionReportsView(),
  const PeerSupport(),
];
}
