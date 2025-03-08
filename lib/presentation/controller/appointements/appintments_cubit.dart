import 'package:eazifly/presentation/controller/appointements/appintments_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentsCubit extends Cubit<AppintmentsState> {
  AppointmentsCubit() : super(AppintmentsInitial());

  static AppointmentsCubit get(context) => BlocProvider.of(context);

  int index = 0;
  void changCalenderIndex(int index) {
    this.index = index;
    emit(ChangeCalIndexState());
  }
}
