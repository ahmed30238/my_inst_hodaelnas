import 'package:eazifly/presentation/controller/notification/notification_cubit.dart';
import 'package:eazifly/presentation/controller/notification/notification_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late NotificationCubit sut;

  setUp(() {
    sut = NotificationCubit();
  });

  tearDown(() {
    sut.close();
  });

  group('NotificationCubit Initial State', () {
    test('should have correct initial values', () {
      expect(sut.state, isA<NotificationInitial>());
      expect(sut.turnedOn, false);
      expect(sut.isSms, false);
      expect(sut.isWhatsApp, false);
    });
  });

  group('changeSwitchState', () {
    test('should set turnedOn to true when value is true', () {
      sut.changeSwitchState(true);
      expect(sut.turnedOn, true);
      expect(sut.state, isA<ChangeNotificationSwitchState>());
    });

    test('should set turnedOn to false when all switches off', () {
      sut.changeSwitchState(false);
      expect(sut.turnedOn, false);
      expect(sut.state, isA<ChangeNotificationSwitchState>());
    });

    test('should keep turnedOn true when sms or whatsapp is on', () {
      sut.isSms = true;
      sut.changeSwitchState(false);
      expect(sut.turnedOn, true);
    });
  });

  group('changeSmsState', () {
    test('should set isSms to true and turnedOn to true', () {
      sut.changeSmsState(true);
      expect(sut.isSms, true);
      expect(sut.turnedOn, true);
      expect(sut.state, isA<ChangeNotificationSmsState>());
    });

    test('should set isSms to false', () {
      sut.changeSmsState(false);
      expect(sut.isSms, false);
      expect(sut.state, isA<ChangeNotificationSmsState>());
    });
  });

  group('changeWhatsAppState', () {
    test('should set isWhatsApp to true and turnedOn to true', () {
      sut.changeWhatsAppState(true);
      expect(sut.isWhatsApp, true);
      expect(sut.turnedOn, true);
      expect(sut.state, isA<ChangeNotificationWhatsAppState>());
    });

    test('should set isWhatsApp to false', () {
      sut.changeWhatsAppState(false);
      expect(sut.isWhatsApp, false);
      expect(sut.state, isA<ChangeNotificationWhatsAppState>());
    });
  });
}