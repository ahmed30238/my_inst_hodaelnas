// import 'package:dartz/dartz.dart';
// import 'package:eazifly/core/base_usecase/base_usecase.dart';
// import 'package:eazifly/core/general_failure/failure.dart';
// import 'package:eazifly/data/models/sessions/get_cancel_reasons.dart';
// import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
// import 'package:eazifly/domain/use_cases/add_meeting_session_content_after_session.dart';
// import 'package:eazifly/domain/use_cases/get_games_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_session_assignmets_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_cancel_session_reason_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_program_quizzes_using_program_id_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_session_content_using_session_id_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_session_reports_usecase.dart';
// import 'package:eazifly/domain/use_cases/post_cancel_session_entities.dart';
// import 'package:eazifly/domain/use_cases/get_session_details_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_user_feedback_usecase.dart';
// import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:mocktail/mocktail.dart';
//
// class MockGetSessionAssignmetsUsecase extends Mock
//     implements GetSessionAssignmentsUseCase {}
//
// class MockGetCancelSessionReasonUsecase extends Mock
//     implements GetCancelSessionReasonUsecase {}
//
// class MockGetProgramQuizzesUsingProgramIdUsecase extends Mock
//     implements GetProgramQuizzesUsingProgramIdUsecase {}
//
// class MockGetSessionsUsingProgramIdUsecase extends Mock
//     implements GetSessionsUsingProgramIdUsecase {}
//
// class MockGetGamesUseCase extends Mock implements GetGamesUseCase {}
//
// class MockGetSessionReportsUsecase extends Mock
//     implements GetSessionReportsUseCase {}
//
// class MockPostCancelSessionUsecase extends Mock
//     implements PostCancelSessionUsecase {}
//
// class MockGetSessionDetailsUseCase extends Mock
//     implements GetSessionDetailsUsecase {}
//
// class MockGetUserFeedbackUsecase extends Mock
//     implements GetUserFeedbackUsecase {}
//
// class MockAddMeetingSessionContentAfterSessionUseCase extends Mock
//     implements AddMeetingSessionContentAfterSessionUseCase {}
//
// class MockGetSessionContentUsingSessionIdUseCase extends Mock
//     implements GetSessionContentUsingSessionIdUseCase {}
//
// void main() {
//   late LectureCubit sut;
//   late MockGetSessionAssignmetsUsecase mockGetSessionAssignmetsUsecase;
//   late MockGetCancelSessionReasonUsecase mockGetCancelSessionReasonUsecase;
//   late MockGetProgramQuizzesUsingProgramIdUsecase
//   mockGetProgramQuizzesUsingProgramIdUsecase;
//   late MockGetSessionsUsingProgramIdUsecase
//   mockGetSessionsUsingProgramIdUsecase;
//   late MockGetSessionReportsUsecase mockGetSessionReportsUsecase;
//   late MockPostCancelSessionUsecase mockPostCancelSessionUsecase;
//   late MockGetSessionDetailsUseCase mockGetSessionDetailsUseCase;
//   late MockGetUserFeedbackUsecase mockGetUserFeedbackUsecase;
//   late MockAddMeetingSessionContentAfterSessionUseCase
//   mockAddMeetingSessionContentAfterSessionUseCase;
//   late MockGetSessionContentUsingSessionIdUseCase
//   mockGetSessionContentUsingSessionIdUseCase;
//   late GetGamesUseCase mockGetGamesUseCase;
//
//   setUp(() {
//     mockGetSessionAssignmetsUsecase = MockGetSessionAssignmetsUsecase();
//     mockGetSessionAssignmetsUsecase = MockGetSessionAssignmetsUsecase();
//     mockGetCancelSessionReasonUsecase = MockGetCancelSessionReasonUsecase();
//     mockGetProgramQuizzesUsingProgramIdUsecase =
//         MockGetProgramQuizzesUsingProgramIdUsecase();
//     mockGetSessionsUsingProgramIdUsecase =
//         MockGetSessionsUsingProgramIdUsecase();
//     mockGetSessionReportsUsecase = MockGetSessionReportsUsecase();
//     mockPostCancelSessionUsecase = MockPostCancelSessionUsecase();
//     mockGetSessionDetailsUseCase = MockGetSessionDetailsUseCase();
//     mockGetUserFeedbackUsecase = MockGetUserFeedbackUsecase();
//     mockGetGamesUseCase = MockGetGamesUseCase();
//     mockAddMeetingSessionContentAfterSessionUseCase =
//         MockAddMeetingSessionContentAfterSessionUseCase();
//     mockGetSessionContentUsingSessionIdUseCase =
//         MockGetSessionContentUsingSessionIdUseCase();
//
//     sut = LectureCubit(
//       getGamesUseCase: mockGetGamesUseCase,
//       getSessionAssignmentUsecase: mockGetSessionAssignmetsUsecase,
//       getCancelSessionReasonUsecase: mockGetCancelSessionReasonUsecase,
//       getProgramQuizzesUsingProgramIdUsecase:
//           mockGetProgramQuizzesUsingProgramIdUsecase,
//       getSessionsUsingProgramIdUseCase: mockGetSessionsUsingProgramIdUsecase,
//       getSessionReportsUsecase: mockGetSessionReportsUsecase,
//       postCancelSessionUsecase: mockPostCancelSessionUsecase,
//       getSessionDetailsUseCase: mockGetSessionDetailsUseCase,
//       getUserFeedbackUseCase: mockGetUserFeedbackUsecase,
//       addMeetingSessionContentAfterSessionUseCase:
//           mockAddMeetingSessionContentAfterSessionUseCase,
//       getSessionContentUsingSessionIdUseCase:
//           mockGetSessionContentUsingSessionIdUseCase,
//     );
//   });
//
//   test("lecture cubit initial values", () {
//     expect(sut.userId, -1);
//     // expect(sut.isReadNote, []);
//     expect(sut.cancelReasonIndex, -1);
//     expect(sut.tabs, [
//       "محتوى المحاضرة",
//       "المواعيد",
//       "الإمتحانات",
//       "التسليمات",
//       "التقارير",
//       "ملاحظات",
//     ]);
//   });
//   group("getCancelSessionReason method testing", () {
//     final dataFromServer = [
//       GetCancelSessionReasonDatumModel.fromJson({"id": 1, "title": "title 1"}),
//       GetCancelSessionReasonDatumModel.fromJson({"id": 2, "title": "title 2"}),
//       GetCancelSessionReasonDatumModel.fromJson({"id": 3, "title": "title 3"}),
//     ];
//     test("test success state", () async {
//       // Arrange
//       final mockResponse = GetCancelSessionReasonEntities(data: dataFromServer);
//       // setup
//       when(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).thenAnswer((_) async => Right(mockResponse));
//
//       // Act
//       await sut.getCancelSessionReason();
//
//       // Assert
//       verify(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).called(1);
//
//       expect(sut.getCancelSessionReasonEntities, mockResponse);
//     });
//     test("error state", () async {
//       // Arrange
//       final mockResponse = ServerFailure(message: "error occured");
//
//       // setups
//       when(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).thenAnswer((invocation) async => Left(mockResponse));
//
//       // Act
//       await sut.getCancelSessionReason();
//
//       verify(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).called(1);
//
//       expect(ServerFailure(message: "error occured"), mockResponse);
//     });
//     test("""test values """, () async {
//       final mockResponse = GetCancelSessionReasonEntities(data: dataFromServer);
//       when(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).thenAnswer((_) async => Right(mockResponse));
//
//       expect(sut.getCancelSessionReasonLoader, false);
//       final future = sut.getCancelSessionReason();
//       expect(sut.getCancelSessionReasonLoader, true);
//       await future;
//       verify(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).called(1);
//       expect(sut.getCancelSessionReasonEntities?.data, dataFromServer);
//       expect(sut.getCancelSessionReasonLoader, false);
//     });
//   });
// }
