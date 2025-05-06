import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_state.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_view/widgets/assignment_body.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_view/widgets/report_form_body.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_view/widgets/student_evaluation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LecturereportCubit extends Cubit<LecturereportState> {
  LecturereportCubit() : super(LecturereportInitial());

  static LecturereportCubit get(context) => BlocProvider.of(context);
  int stepperIndex = 0;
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

  TextEditingController deadlineController = TextEditingController();
  TextEditingController assignmentAddressController = TextEditingController();
  TextEditingController assignmentTextController = TextEditingController();

  bool addAssignment = false;
  onAddAssignment(bool value) {
    addAssignment = value;
    emit(ToggleAddAssignmentState());
  }

  List<Widget> bodiesList = [
    const ReportFormBody(),
    const LectureAssignment(),
    const StudentEvaluation(),
  ];
}
