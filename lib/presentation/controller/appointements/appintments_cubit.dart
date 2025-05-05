import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentsCubit extends Cubit<AppintmentsState> {
  AppointmentsCubit({

    required this.getMySessionsUsecase,
  }
    )
      : super(AppintmentsInitial());

  static AppointmentsCubit get(context) => BlocProvider.of(context);

  int index = 0;
  void changCalenderIndex(int index) {
    this.index = index;
    emit(ChangeCalIndexState());
  }

  GetMySessionsUsecase getMySessionsUsecase;
  GetMySessionsEntities? getMySessionsEntities;
  void getSessionsByDate({String? date}) async {
    emit(GetSessionsLoadingState());
    var res = await getMySessionsUsecase.call(
        parameter: GetMySessionsParameters(
      date: date,
    ));
    res.fold(
      (l) {
        emit(GetSessionsErrorState(error: l.message));
      },
      (r) {
        getMySessionsEntities = r;
        emit(GetSessionsSuccessState());
      },
    );
  }
}
