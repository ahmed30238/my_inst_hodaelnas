import 'package:eazifly/presentation/controller/notification/notification_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationInitial());
  static NotificationCubit get(context) => BlocProvider.of(context);

  bool turnedOn = false;
  bool isSms = false;
  bool isWhatsApp = false;

  void changeSwitchState(bool value) {
    if (isSms || isWhatsApp) {
      turnedOn = true;
    } else {
      turnedOn = value;
    }
    emit(ChangeNotificationSwitchState());
  }

  void changeSmsState(bool value) {
    if (value) {
      turnedOn = true;
    }
    isSms = value;
    emit(ChangeNotificationSmsState());
  }

  void changeWhatsAppState(bool value) {
    if (value) {
      turnedOn = true;
    }
    isWhatsApp = value;
    emit(ChangeNotificationWhatsAppState());
  }
}
