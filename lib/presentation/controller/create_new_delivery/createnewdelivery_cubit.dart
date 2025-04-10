import 'package:eazifly/data/models/sessions/assignment/store_assignment_tojson.dart';
import 'package:eazifly/domain/entities/post_session_assignment_entities.dart';
import 'package:eazifly/domain/entities/update_session_assignment_entities.dart';
import 'package:eazifly/domain/use_cases/post_session_assignment_usecase.dart';
import 'package:eazifly/domain/use_cases/update_session_assignment_usecase.dart';
import 'package:eazifly/presentation/controller/create_new_delivery/createnewdelivery_state.dart';
import 'package:eazifly/presentation/view/create_new_delivery/widgets/chosen_program_for_exam_body.dart';
import 'package:eazifly/presentation/view/create_new_delivery/widgets/chosen_studets_for_exam_body.dart';
import 'package:eazifly/presentation/view/create_new_delivery/widgets/filling_data_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreatenewdeliveryCubit extends Cubit<CreatenewdeliveryState> {
  CreatenewdeliveryCubit({
    required this.postSessionAssignmentUsecase,
    required this.updateSessionAssignmentUsecase,
  }) : super(CreatenewdeliveryInitial());
  static CreatenewdeliveryCubit get(context) => BlocProvider.of(context);
  int stepperIndex = 0;
  void changeStepperIndex(int index) {
    stepperIndex = index;
    emit(ChangeStepperInexState());
  }

  void incrementStepperIndex() {
    stepperIndex++;
    emit(IncrementStepperInexState());
  }

  void decrementStepperIndex() {
    stepperIndex--;
    emit(DecrementStepperInexState());
  }

  var testScreens = [
    const ChosenProgramForExamBody(),
    const FillingDataBody(),
    const ChosenStudentsForExamBody(),
  ];

  List<bool> checked = [];
  bool isAllChecked = false;

  void changeAllCheckedValue() {
    isAllChecked = !isAllChecked;
    emit(ChangeIsAllCheckedState());
  }

  changeCheckBoxVal(int btnNum) {
    checked[btnNum] = !checked[btnNum];
    emit(CheckBoxValState());
  }

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController deliveryTextController = TextEditingController();
  TextEditingController deadlineController = TextEditingController();
  TextEditingController deliveryAddressController = TextEditingController();

  //! ############# API #############

  PostSessionAssignmentUsecase postSessionAssignmentUsecase;
  PostSessionAssignmentEntities? postSessionAssignmentEntities;
  bool postSessionAssignmentLoader = false;
  Future<void> postSessionAssignment() async {
    if (formKey.currentState!.validate()) {
      postSessionAssignmentLoader = true;
      emit(PostSessionAssignmentLoadingState());
      PostSessionAssignmentTojson data = PostSessionAssignmentTojson(
        deadline: deadlineController.text,
        meetingSessionId: 1,
        textAr: deliveryTextController.text,
        textEn: deliveryTextController.text,
        titleAr: deliveryTextController.text,
        titleEn: deliveryTextController.text,
      );
      var res = await postSessionAssignmentUsecase.call(
          parameter: PostSessionAssignmentParameters(data: data));
      res.fold(
        (l) {
          postSessionAssignmentLoader = false;

          emit(PostSessionAssignmentErrorState(errorMessage: l.message));
        },
        (r) {
          postSessionAssignmentLoader = false;

          postSessionAssignmentEntities = r;
          emit(PostSessionAssignmentSuccessState());
        },
      );
    }
  }

  UpdateSessionAssignmentUsecase updateSessionAssignmentUsecase;
  UpdateSessionAssignmentEntities? updateSessionAssignmentEntities;
  bool updateSessionAssignmentLoader = false;
  Future<void> updateSessionAssignment() async {
    if (formKey.currentState!.validate()) {
      updateSessionAssignmentLoader = true;
      emit(UpdateSessionAssignmentLoadingState());
      PostSessionAssignmentTojson data = PostSessionAssignmentTojson(
        deadline: deadlineController.text,
        meetingSessionId: 1,
        textAr: deliveryTextController.text,
        textEn: deliveryTextController.text,
        titleAr: deliveryTextController.text,
        titleEn: deliveryTextController.text,
      );
      var res = await updateSessionAssignmentUsecase.call(
        parameter: UpdateSessionAssignmentParameters(
          data: data,
          assignmentId: 1, // todo required assignment id.
        ),
      );
      res.fold(
        (l) {
          updateSessionAssignmentLoader = false;

          emit(UpdateSessionAssignmentErrorState(errorMessage: l.message));
        },
        (r) {
          updateSessionAssignmentLoader = false;

          updateSessionAssignmentEntities = r;
          emit(UpdateSessionAssignmentSuccessState());
        },
      );
    }
  }

  clearControllers() {
    deadlineController.clear();
    deliveryAddressController.clear();
    deliveryTextController.clear();
  }

  //! close Cubit
  @override
  Future<void> close() {
    deadlineController.dispose();
    deliveryAddressController.dispose();
    deliveryTextController.dispose();
    return super.close();
  }
}
