import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/domain/use_cases/get_my_sessions_usecase.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_state.dart';
import 'package:eazifly/presentation/controller/common/get_session_mixin.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentsCubit extends Cubit<AppointmentsState>
    with GetSessionsMixin<AppointmentsState> {
  AppointmentsCubit({required this.getMySessionsUseCase})
    : super(AppointmentsInitial());

  static AppointmentsCubit get(context) => BlocProvider.of(context);

  int index = 0;

  final next7Days = getNext7Days();
  final next7DayNames = getNext7DayNames();

  void changCalenderIndex(int index) {
    this.index = index;
    emit(ChangeCalIndexState());
  }

  void incrementCalenderIndex() {
    if (index < next7Days.length - 1) {
      index++;
      getSessionsByDate(date: next7Days[index].toString().substring(0, 11));
    }
    emit(IncrementCalIndexState());
  }

  void decrementCalenderIndex() {
    if (index > 0) {
      index--;
      getSessionsByDate(date: next7Days[index].toString().substring(0, 11));
    }
    emit(DecrementCalIndexState());
  }

  final ScrollController _sessionByDateScrollController = ScrollController();

  ScrollController get sessionByDateScrollController =>
      _sessionByDateScrollController;

  Future<void> getSessionsByDate({
    required String date,
    bool isLoadMore = false,
  }) async {
    await fetchSessions(date: date, isLoadMore: false);
  }

  @override
  void emitErrorState(String errorMessage) =>
      emit(GetSessionsErrorState(error: errorMessage));

  @override
  void emitLoadMoreErrorState(String errorMessage) =>
      emit(GetSessionsLoadMoreErrorState(errorMessage: errorMessage));

  @override
  void emitLoadMoreState() => emit(GetSessionsLoadMoreState());

  @override
  void emitLoadingState() => emit(GetSessionsLoadingState());

  @override
  void emitSuccessState() => emit(GetSessionsSuccessState());

  @override
  final GetMySessionsUseCase getMySessionsUseCase;
}
