import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/data/models/sessions/assignment/store_assignment_tojson.dart';
import 'package:eazifly/domain/entities/post_session_assignment_entities.dart';
import 'package:eazifly/domain/use_cases/post_session_assignment_usecase.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_state.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_view/widgets/assignment_body.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_view/widgets/report_form_body.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_view/widgets/student_evaluation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LecturereportCubit extends Cubit<LecturereportState> {
  LecturereportCubit({required this.postSessionAssignmentUsecase})
      : super(LecturereportInitial());

  static LecturereportCubit get(context) => BlocProvider.of(context);
  int stepperIndex = 0;
  GlobalKey<FormState> assignmentFormKey = GlobalKey<FormState>();
  TextEditingController assignmentDeadlineController = TextEditingController();
  TextEditingController assignmentAddressController = TextEditingController();
  TextEditingController assignmentTextController = TextEditingController();
  incrementStepperIndex({bool? noAssignment = false}) {
    if (stepperIndex < bodiesList.length) {
      noAssignment! ? stepperIndex += 2 : stepperIndex += 1;
    }
    emit(IncrementStepperIndexState());
  }

  decrementStepperIndex(BuildContext context) {
    if (stepperIndex > 0) {
      stepperIndex--;
    } else {
      back(context);
    }
    emit(IncrementStepperIndexState());
  }

  double rate = 1;
  onUpdateRate(double value) {
    rate = value;
    print("Updated");
    emit(UpdateRateState());
  }

  bool addAssignment = false;
  onAddAssignment(bool value) {
    addAssignment = value;
    emit(ToggleAddAssignmentState());
  }
  //! ############# API #############

  PostSessionAssignmentUsecase postSessionAssignmentUsecase;
  PostSessionAssignmentEntities? postSessionAssignmentEntities;
  bool postSessionAssignmentLoader = false;
  Future<void> postSessionAssignment() async {
    if (assignmentFormKey.currentState!.validate()) {
      postSessionAssignmentLoader = true;
      emit(PostSessionAssignmentLoadingState());
      PostSessionAssignmentTojson data = PostSessionAssignmentTojson(
        deadline: assignmentDeadlineController.text,
        meetingSessionId: 1,
        textAr: assignmentTextController.text,
        textEn: assignmentTextController.text,
        titleAr: assignmentAddressController.text,
        titleEn: assignmentAddressController.text,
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
          clearAssignmentFields();
          incrementStepperIndex();
        },
      );
    }
  }

  List<Widget> bodiesList = [
    const ReportFormBody(),
    const LectureAssignment(),
    const StudentEvaluation(),
  ];
  clearAssignmentFields() {
    assignmentAddressController.clear();
    assignmentDeadlineController.clear();
    assignmentTextController.clear();
  }

  @override
  Future<void> close() {
    assignmentAddressController.dispose();
    assignmentDeadlineController.dispose();
    assignmentTextController.dispose();
    return super.close();
  }
}
