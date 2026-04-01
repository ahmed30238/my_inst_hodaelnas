import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/details/get_cancelation_requests_model.dart';
import 'package:eazifly/domain/entities/get_cancelation_requests_entities.dart';
import 'package:eazifly/domain/use_cases/get_cancelation_requests_usecase.dart';
import 'package:eazifly/presentation/controller/cancelation_requests/cancelation_requests_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// Mocks
class MockGetCancelationRequestsUsecase extends Mock
    implements GetCancelationRequestsUsecase {}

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
    final mockApprovedRequest = CancelationRequestDatumModel.fromJson({
      "id": 1,
      "status": "approved",
      "reason": "Test reason",
      "notes": "Test notes",
    });

    final mockPendingRequest = CancelationRequestDatumModel.fromJson({
      "id": 2,
      "status": "pending",
      "reason": "Test reason",
      "notes": "Test notes",
    });

    final mockCanceledRequest = CancelationRequestDatumModel.fromJson({
      "id": 3,
      "status": "canceled",
      "reason": "Test reason",
      "notes": "Test notes",
    });

    final dataFromServer = [
      mockApprovedRequest,
      mockPendingRequest,
      mockCanceledRequest,
    ];

    test("should return success state", () async {
      final mockResponse = GetCancelationRequestsEntity(
        data: dataFromServer,
        status: 200,
        message: "Success",
      );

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
      final mockResponse = GetCancelationRequestsEntity(
        data: dataFromServer,
        status: 200,
        message: "Success",
      );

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
      final emptyResponse = GetCancelationRequestsEntity(
        data: [],
        status: 200,
        message: "Success",
      );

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
      final nullDataResponse = GetCancelationRequestsEntity(
        data: null,
        status: 200,
        message: "Success",
      );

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
        CancelationRequestDatumModel.fromJson({
          "id": 1,
          "status": "approved",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 2,
          "status": "approved",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 3,
          "status": "pending",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 4,
          "status": "approved",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 5,
          "status": "canceled",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 6,
          "status": "canceled",
          "reason": "Test",
          "notes": "Test",
        }),
      ];

      final mockResponse = GetCancelationRequestsEntity(
        data: multipleRequestsData,
        status: 200,
        message: "Success",
      );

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
        CancelationRequestDatumModel.fromJson({
          "id": 1,
          "status": "approved",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 2,
          "status": "pending",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 3,
          "status": "approved",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 4,
          "status": "canceled",
          "reason": "Test",
          "notes": "Test",
        }),
      ];

      final mockResponse = GetCancelationRequestsEntity(
        data: mixedStatusData,
        status: 200,
        message: "Success",
      );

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
        CancelationRequestDatumModel.fromJson({
          "id": 1,
          "status": "approved",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 2,
          "status": "pending",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 3,
          "status": "pending",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 4,
          "status": "canceled",
          "reason": "Test",
          "notes": "Test",
        }),
      ];

      final mockResponse = GetCancelationRequestsEntity(
        data: mixedStatusData,
        status: 200,
        message: "Success",
      );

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
        CancelationRequestDatumModel.fromJson({
          "id": 1,
          "status": "approved",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 2,
          "status": "pending",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 3,
          "status": "canceled",
          "reason": "Test",
          "notes": "Test",
        }),
        CancelationRequestDatumModel.fromJson({
          "id": 4,
          "status": "canceled",
          "reason": "Test",
          "notes": "Test",
        }),
      ];

      final mockResponse = GetCancelationRequestsEntity(
        data: mixedStatusData,
        status: 200,
        message: "Success",
      );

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

    test("should preserve all data fields correctly", () async {
      final requestWithFullData = CancelationRequestDatumModel.fromJson({
        "id": 1,
        "status": "approved",
        "reason": "Medical emergency",
        "notes": "Doctor's appointment",
      });

      final mockResponse = GetCancelationRequestsEntity(
        data: [requestWithFullData],
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetCancelationRequestsUsecase.call(parameter: NoParameter()),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getCancelationRequests();

      expect(sut.approvedCancelledSessions.first.id, 1);
      expect(sut.approvedCancelledSessions.first.status, "approved");
      expect(sut.approvedCancelledSessions.first.reason, "Medical emergency");
      expect(sut.approvedCancelledSessions.first.notes, "Doctor's appointment");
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

    testWidgets("tab controller listener should work",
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
      expect(sut.tabController!.index, 0);
    });
  });
}