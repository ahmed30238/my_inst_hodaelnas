import 'package:eazifly/domain/entities/get_latest_notifications_entities.dart';
import 'package:eazifly/domain/entities/read_notification_entities.dart';
import 'package:eazifly/domain/use_cases/get_latest_notification_usecase.dart';
import 'package:eazifly/domain/use_cases/read_notification_usecase.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeNotificationCubit extends Cubit<HomeNotificationState> {
  HomeNotificationCubit({
    required this.getLatestNotificationsUsecase,
    required this.readNotificationUsecase,
  }) : super(HomeNotificationInitial());
  static HomeNotificationCubit get(context) => BlocProvider.of(context);
  final ScrollController _scrollController = ScrollController();
  ScrollController get scrollController => _scrollController;

  scrollControllerMethod() {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        fetchNotifications();
      }
    });
  }

  final GetLatestNotificationUsecase getLatestNotificationsUsecase;
  GetLatestNotificationsEntities? latestNotificationEntities;

  final List<GetLatestNotificationDatumEntities> _notifications = [];
  List<GetLatestNotificationDatumEntities> get notifications => _notifications;
  void addRealTimeNotification(
      GetLatestNotificationDatumEntities notification) {
    _notifications.insert(0, notification);
    emit(NotificationSuccess());
  }

  int _offset = 0;
  final int _limit = 10;
  bool _isFetching = false;
  bool hasMore = true;

  Future<void> fetchNotifications({
    bool isInitial = false,
    String type = 'instructor',
  }) async {
    if (_isFetching || !hasMore) return;

    _isFetching = true;

    if (isInitial) {
      emit(NotificationLoading());
      _notifications.clear();
      _offset = 0;
      hasMore = true;
    }

    try {
      final result = await getLatestNotificationsUsecase.call(
        parameter: GetLatestNotificationParameters(
          offset: _offset,
          type: type,
        ),
      );

      result.fold(
        (failure) {
          emit(NotificationError());
        },
        (entities) {
          final newItems = entities.data;

          if (newItems != null && newItems.isNotEmpty) {
            _notifications.addAll(newItems);
            _offset += newItems.length;
            hasMore = newItems.length == _limit;
          } else {
            hasMore = false;
          }

          emit(NotificationSuccess());
        },
      );
    } catch (e) {
      emit(NotificationError());
    } finally {
      _isFetching = false;
    }
  }

  final List<bool> _isRead = [];
  List<bool> get isRead => _isRead;
  makeNotificationRead(int index) {
    if (_isRead[index] == false) {
      _isRead[index] = true;
      emit(NotificationSuccess());
    }
  }
  ReadNotificationEntities? readNotificationEntities;
  ReadNotificationUsecase readNotificationUsecase;
  Future<void> readNotification(int index) async {
    emit(ReadNotificationLoadingState());

    final result = await readNotificationUsecase.call(
      parameter: ReadNotificationParameters(
        notificationId: notifications[index].id ?? -1,
      ),
    );
    result.fold(
      (l) {
        emit(ReadNotificationErrorState(errorMessage: l.message));
      },
      (r) {
        emit(ReadNotificationSuccessState());
      },
    );
  }

  void reset() {
    _notifications.clear();
    _offset = 0;
    hasMore = true;
    emit(NotificationInitial());
  }
}
