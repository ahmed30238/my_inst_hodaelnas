import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/entities/get_cancelation_requests_entities.dart';
import 'package:eazifly/domain/use_cases/get_cancelation_requests_usecase.dart';
import 'package:eazifly/presentation/controller/cancelation_requests/cancelation_requests_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// Mocks
class MockGetCancelationRequestsUsecase extends Mock
    implements GetCancelationRequestsUsecase {}

class MockTickerProvider extends Mock implements TickerProvider {}

void main() {
  late CancelationRequestsCubit sut;
  late MockGetCancelationRequestsUsecase mockGetCancelationRequestsUsecase;

  setUp(() {
    mockGetCancelationRequestsUsecase = MockGetCancelationRequestsUsecase();

    sut = CancelationRequestsCubit(
      getCancelationRequestsUsecase: mockGetCancelationRequestsUsecase,
    );
  });

  tearDown(() {
    sut.close();
  });

  test("cancelation requests cubit initial values", () {
    expect(sut.tabs.length, 3);
    expect(sut.tabs[0], "قيد المراجعة");
    expect(sut.tabs[1], "تم الموافقة عليها");
    expect(sut.tabs[2], "تم رفضها");
    expect(sut.bodies.length, 3);
    expect(sut.tabController, null);
    expect(sut.getCancelationRequestsEntity, null);
    expect(sut.approvedCancelledSessions, isEmpty);
    expect(sut.declindedCancelledSessions, isEmpty);
    expect(sut.pendingCancelledSessions, isEmpty);
    expect(sut.getCancelationRequestsLoader, false);
  });

  group("getCancelationRequests", () {
    final mockApprovedRequest = CancelationRequestDatumEntity(
      id: 1,
      status: 'approved',
    );

    final mockPendingRequest = CancelationRequestDatumEntity(
      id: 2,
      status: 'pending',
    );

    final mockCanceledRequest = CancelationRequestDatumEntity(
      id: 3,
      status: 'canceled',
    );

    final dataFromServer = [
      mockApprovedRequest,
      mockPendingRequest,
      mockCanceledRequest,
    ];

    test("should return success state", () async {
      final mockResponse = GetCancelationRequestsEntity(data: dataFromServer);

      when(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getCancelationRequests();

      verify(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).called(1);
      expect(sut.getCancelationRequestsEntity, mockResponse);
      expect(sut.getCancelationRequestsLoader, false);
      expect(sut.approvedCancelledSessions.length, 1);
      expect(sut.approvedCancelledSessions.first.status, 'approved');
      expect(sut.pendingCancelledSessions.length, 1);
      expect(sut.pendingCancelledSessions.first.status, 'pending');
      expect(sut.declindedCancelledSessions.length, 1);
      expect(sut.declindedCancelledSessions.first.status, 'canceled');
    });

    test("should return error state", () async {
      final mockResponse = ServerFailure(message: "error occurred");

      when(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).thenAnswer((_) async => Left(mockResponse));

      await sut.getCancelationRequests();

      verify(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).called(1);
      expect(sut.getCancelationRequestsLoader, false);
    });

    test("should handle loader states correctly", () async {
      final mockResponse = GetCancelationRequestsEntity(data: dataFromServer);

      when(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).thenAnswer((_) async => Right(mockResponse));

      expect(sut.getCancelationRequestsLoader, false);
      final future = sut.getCancelationRequests();
      expect(sut.getCancelationRequestsLoader, true);
      await future;
      expect(sut.getCancelationRequestsLoader, false);
    });

    test("should handle empty data list correctly", () async {
      final emptyResponse = GetCancelationRequestsEntity(data: []);

      when(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).thenAnswer((_) async => Right(emptyResponse));

      await sut.getCancelationRequests();

      verify(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).called(1);
      expect(sut.approvedCancelledSessions, isEmpty);
      expect(sut.pendingCancelledSessions, isEmpty);
      expect(sut.declindedCancelledSessions, isEmpty);
    });

    test("should handle null data correctly", () async {
      final nullDataResponse = GetCancelationRequestsEntity(data: null);

      when(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).thenAnswer((_) async => Right(nullDataResponse));

      await sut.getCancelationRequests();

      verify(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).called(1);
      expect(sut.approvedCancelledSessions, isEmpty);
      expect(sut.pendingCancelledSessions, isEmpty);
      expect(sut.declindedCancelledSessions, isEmpty);
    });

    test("should filter multiple requests of same status correctly", () async {
      final multipleRequestsData = [
        CancelationRequestDatumEntity(id: 1, status: 'approved'),
        CancelationRequestDatumEntity(id: 2, status: 'approved'),
        CancelationRequestDatumEntity(id: 3, status: 'pending'),
        CancelationRequestDatumEntity(id: 4, status: 'approved'),
        CancelationRequestDatumEntity(id: 5, status: 'canceled'),
        CancelationRequestDatumEntity(id: 6, status: 'canceled'),
      ];

      final mockResponse =
          GetCancelationRequestsEntity(data: multipleRequestsData);

      when(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getCancelationRequests();

      verify(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).called(1);
      expect(sut.approvedCancelledSessions.length, 3);
      expect(sut.pendingCancelledSessions.length, 1);
      expect(sut.declindedCancelledSessions.length, 2);
    });

    test("should only include approved status in approvedCancelledSessions",
        () async {
      final mixedStatusData = [
        CancelationRequestDatumEntity(id: 1, status: 'approved'),
        CancelationRequestDatumEntity(id: 2, status: 'pending'),
        CancelationRequestDatumEntity(id: 3, status: 'approved'),
        CancelationRequestDatumEntity(id: 4, status: 'canceled'),
      ];

      final mockResponse = GetCancelationRequestsEntity(data: mixedStatusData);

      when(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getCancelationRequests();

      expect(sut.approvedCancelledSessions.length, 2);
      expect(
        sut.approvedCancelledSessions.every((req) => req.status == 'approved'),
        true,
      );
    });

    test("should only include pending status in pendingCancelledSessions",
        () async {
      final mixedStatusData = [
        CancelationRequestDatumEntity(id: 1, status: 'approved'),
        CancelationRequestDatumEntity(id: 2, status: 'pending'),
        CancelationRequestDatumEntity(id: 3, status: 'pending'),
        CancelationRequestDatumEntity(id: 4, status: 'canceled'),
      ];

      final mockResponse = GetCancelationRequestsEntity(data: mixedStatusData);

      when(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getCancelationRequests();

      expect(sut.pendingCancelledSessions.length, 2);
      expect(
        sut.pendingCancelledSessions.every((req) => req.status == 'pending'),
        true,
      );
    });

    test("should only include canceled status in declindedCancelledSessions",
        () async {
      final mixedStatusData = [
        CancelationRequestDatumEntity(id: 1, status: 'approved'),
        CancelationRequestDatumEntity(id: 2, status: 'pending'),
        CancelationRequestDatumEntity(id: 3, status: 'canceled'),
        CancelationRequestDatumEntity(id: 4, status: 'canceled'),
      ];

      final mockResponse = GetCancelationRequestsEntity(data: mixedStatusData);

      when(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getCancelationRequests();

      expect(sut.declindedCancelledSessions.length, 2);
      expect(
        sut.declindedCancelledSessions.every((req) => req.status == 'canceled'),
        true,
      );
    });
  });

  group("intitTabController", () {
    testWidgets("should initialize tab controller correctly",
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) {
                sut.intitTabController(tester);
                return Container();
              },
            ),
          ),
        ),
      );

      expect(sut.tabController, isNotNull);
      expect(sut.tabController!.length, 3);
    });

    testWidgets("tab controller should have correct initial index",
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) {
                sut.intitTabController(tester);
                return Container();
              },
            ),
          ),
        ),
      );

      expect(sut.tabController!.index, 0);
    });
  });
}