import 'package:eazifly/domain/entities/get_latest_notifications_entities.dart';
import 'package:eazifly/domain/use_cases/get_latest_notification_usecase.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeNotificationCubit extends Cubit<HomeNotificationState> {
  HomeNotificationCubit({required this.getLatestNotificationsUsecase})
      : super(HomeNotificationInitial());
  static HomeNotificationCubit get(context) => BlocProvider.of(context);

  final GetLatestNotificationUsecase getLatestNotificationsUsecase;
  GetLatestNotificationsEntities? latestNotificationEntities;

  final List<GetLatestNotificationDatumEntities> _notifications = [];
  List<GetLatestNotificationDatumEntities> get notifications => _notifications;
  void addRealTimeNotification(
      GetLatestNotificationDatumEntities notification) {
    _notifications.insert(0, notification);
    emit(NotificationSuccess());
  }

  int _offset = 5;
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
      _offset = 5;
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

  void reset() {
    _notifications.clear();
    _offset = 0;
    hasMore = true;
    emit(NotificationInitial());
  }
}
