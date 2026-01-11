// import 'package:dartz/dartz.dart';
// import 'package:eazifly/core/base_usecase/base_usecase.dart';
// import 'package:eazifly/core/general_failure/failure.dart';
// import 'package:eazifly/core/no_return_data_model/no_return_data_entity.dart';
// import 'package:eazifly/data/models/games/get_games_model.dart';
// import 'package:eazifly/data/models/sessions/get_cancel_reasons.dart';
// import 'package:eazifly/domain/entities/general_entities/taps_entities/assignments_entity.dart';
// import 'package:eazifly/domain/entities/general_entities/taps_entities/quiz_entities.dart';
// import 'package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart';
// import 'package:eazifly/domain/entities/general_entities/taps_entities/session_list_entities.dart';
// import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
// import 'package:eazifly/domain/entities/get_games_categories.dart';
// import 'package:eazifly/domain/entities/get_games_entity.dart';
// import 'package:eazifly/domain/entities/get_session_content_using_session_id_entity.dart';
// import 'package:eazifly/domain/entities/get_session_details_entities.dart';
// import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
// import 'package:eazifly/domain/use_cases/add_meeting_session_content_after_session.dart';
// import 'package:eazifly/domain/use_cases/get_cancel_session_reason_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_games_categories_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_games_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_program_quizzes_using_program_id_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_session_assignmets_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_session_content_using_session_id_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_session_details_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_session_reports_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_sessions_using_program_id_usecase.dart';
// import 'package:eazifly/domain/use_cases/get_user_feedback_usecase.dart';
// import 'package:eazifly/domain/use_cases/post_cancel_session_entities.dart';
// import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:mocktail/mocktail.dart';

// // Mocks
// class MockGetSessionAssignmetsUsecase extends Mock
//     implements GetSessionAssignmentsUseCase {}

// class MockGetCancelSessionReasonUsecase extends Mock
//     implements GetCancelSessionReasonUsecase {}

// class MockGetProgramQuizzesUsingProgramIdUsecase extends Mock
//     implements GetProgramQuizzesUsingProgramIdUsecase {}

// class MockGetSessionsUsingProgramIdUsecase extends Mock
//     implements GetSessionsUsingProgramIdUsecase {}

// class MockGetGamesUseCase extends Mock implements GetGamesUseCase {}

// class MockGetGamesCategoriesUseCase extends Mock
//     implements GetGamesCategoriesUseCase {}

// class MockGetSessionReportsUsecase extends Mock
//     implements GetSessionReportsUseCase {}

// class MockPostCancelSessionUsecase extends Mock
//     implements PostCancelSessionUsecase {}

// class MockGetSessionDetailsUseCase extends Mock
//     implements GetSessionDetailsUsecase {}

// class MockGetUserFeedbackUsecase extends Mock
//     implements GetUserFeedbackUsecase {}

// class MockAddMeetingSessionContentAfterSessionUseCase extends Mock
//     implements AddMeetingSessionContentAfterSessionUseCase {}

// class MockGetSessionContentUsingSessionIdUseCase extends Mock
//     implements GetSessionContentUsingSessionIdUseCase {}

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
//   late MockGetGamesUseCase mockGetGamesUseCase;
//   late MockGetGamesCategoriesUseCase mockGetGamesCategoriesUseCase;

//   setUp(() {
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
//     mockGetGamesCategoriesUseCase = MockGetGamesCategoriesUseCase();
//     mockAddMeetingSessionContentAfterSessionUseCase =
//         MockAddMeetingSessionContentAfterSessionUseCase();
//     mockGetSessionContentUsingSessionIdUseCase =
//         MockGetSessionContentUsingSessionIdUseCase();

//     sut = LectureCubit(
//       getGamesUseCase: mockGetGamesUseCase,
//       getGamesCategoriesUseCase: mockGetGamesCategoriesUseCase,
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

//   tearDown(() {
//     sut.close();
//   });

//   test("lecture cubit initial values", () {
//     expect(sut.userId, -1);
//     expect(sut.cancelReasonIndex, -1);
//     expect(sut.currentProgramId, -1);
//     expect(sut.tabs.length, 7);
//     expect(sut.notStartedTabs.length, 6);
//     expect(sut.getSessionContentUsingSessionIdLoader, false);
//     expect(sut.getGamesLoader, false);
//     expect(sut.getSessionsUsingProgramIdLoader, false);
//     expect(sut.getProgramQuizzesUsingProgramIdLoader, false);
//     expect(sut.getSessionAssignmentsLoader, false);
//     expect(sut.getSessionReportsLoader, false);
//     expect(sut.getFeedbackLoader, false);
//   });

//   group("fillUserId", () {
//     test("should update userId correctly", () {
//       sut.fillUserId(123);
//       expect(sut.userId, 123);
//     });
//   });

//   group("fillCurrentProgramId", () {
//     test("should update currentProgramId correctly", () {
//       sut.fillCurrentProgramId(456);
//       expect(sut.currentProgramId, 456);
//     });
//   });

//   group("changeCancelReasonIndex", () {
//     test("should update cancelReasonIndex correctly", () {
//       sut.changeCancelReasonIndex(2);
//       expect(sut.cancelReasonIndex, 2);
//     });
//   });

//   group("getCancelSessionReason", () {
//     final dataFromServer = [
//       GetCancelSessionReasonDatumModel.fromJson({"id": 1, "title": "title 1"}),
//       GetCancelSessionReasonDatumModel.fromJson({"id": 2, "title": "title 2"}),
//       GetCancelSessionReasonDatumModel.fromJson({"id": 3, "title": "title 3"}),
//     ];

//     test("should return success state", () async {
//       final mockResponse = GetCancelSessionReasonEntities(data: dataFromServer);

//       when(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).thenAnswer((_) async => Right(mockResponse));

//       await sut.getCancelSessionReason();

//       verify(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).called(1);
//       expect(sut.getCancelSessionReasonEntities, mockResponse);
//       expect(sut.getCancelSessionReasonLoader, false);
//     });

//     test("should return error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).thenAnswer((_) async => Left(mockResponse));

//       await sut.getCancelSessionReason();

//       verify(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).called(1);
//       expect(sut.getCancelSessionReasonLoader, false);
//     });

//     test("should handle loader states correctly", () async {
//       final mockResponse = GetCancelSessionReasonEntities(data: dataFromServer);

//       when(
//         () => mockGetCancelSessionReasonUsecase.call(parameter: NoParameter()),
//       ).thenAnswer((_) async => Right(mockResponse));

//       expect(sut.getCancelSessionReasonLoader, false);
//       final future = sut.getCancelSessionReason();
//       expect(sut.getCancelSessionReasonLoader, true);
//       await future;
//       expect(sut.getCancelSessionReasonLoader, false);
//     });
//   });

//   group("getSessionContentUsingSessionId", () {
//     test("should load session content successfully", () async {
//       final mockResponse = GetSessionContentUsingSessionIdEntity(
//         data: [],
//         meta: null,
//       );

//       when(
//         () => mockGetSessionContentUsingSessionIdUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Right(mockResponse));

//       await sut.getSessionContentUsingSessionId(sessionId: 1);

//       verify(
//         () => mockGetSessionContentUsingSessionIdUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getSessionContentUsingSessionIdLoader, false);
//       expect(sut.currentSessionContentPage, 2);
//     });

//     test("should handle error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () => mockGetSessionContentUsingSessionIdUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Left(mockResponse));

//       await sut.getSessionContentUsingSessionId(sessionId: 1);

//       verify(
//         () => mockGetSessionContentUsingSessionIdUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getSessionContentUsingSessionIdLoader, false);
//     });
//   });

//   group("getGames", () {
//     test("should load games successfully", () async {
//       final mockResponse = GetGamesEntity(data: [], meta: null);

//       when(
//         () => mockGetGamesUseCase.call(parameter: any(named: 'parameter')),
//       ).thenAnswer((_) async => Right(mockResponse));

//       await sut.getGames(programId: 1);

//       verify(
//         () => mockGetGamesUseCase.call(parameter: any(named: 'parameter')),
//       ).called(1);
//       expect(sut.getGamesLoader, false);
//       expect(sut.currentGamesPage, 2);
//     });

//     test("should handle error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () => mockGetGamesUseCase.call(parameter: any(named: 'parameter')),
//       ).thenAnswer((_) async => Left(mockResponse));

//       await sut.getGames(programId: 1);

//       verify(
//         () => mockGetGamesUseCase.call(parameter: any(named: 'parameter')),
//       ).called(1);
//       expect(sut.getGamesLoader, false);
//     });
//   });

//   group("getGamesCategories", () {
//     test("should load categories successfully", () async {
//       final mockResponse = GetGamesCategoriesEntity(data: [], meta: null);

//       when(
//         () => mockGetGamesCategoriesUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Right(mockResponse));

//       await sut.getGamesCategories();

//       verify(
//         () => mockGetGamesCategoriesUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getGamesCategoriesLoader, false);
//       expect(sut.currentGamesCategoriesPage, 2);
//     });

//     test("should handle error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () => mockGetGamesCategoriesUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Left(mockResponse));

//       await sut.getGamesCategories();

//       verify(
//         () => mockGetGamesCategoriesUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getGamesCategoriesLoader, false);
//     });
//   });

//   group("getSessionsUsingProgramId", () {
//     test("should load sessions successfully", () async {
//       final mockResponse = GeneralSessionsListEntity(data: [], meta: null);

//       when(
//         () => mockGetSessionsUsingProgramIdUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Right(mockResponse));

//       await sut.getSessionsUsingProgramId(programId: 1);

//       verify(
//         () => mockGetSessionsUsingProgramIdUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getSessionsUsingProgramIdLoader, false);
//       expect(sut.currentSessionsPage, 2);
//     });

//     test("should handle error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () => mockGetSessionsUsingProgramIdUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Left(mockResponse));

//       await sut.getSessionsUsingProgramId(programId: 1);

//       verify(
//         () => mockGetSessionsUsingProgramIdUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getSessionsUsingProgramIdLoader, false);
//     });
//   });

//   group("getQuizzesUsingProgramId", () {
//     test("should load quizzes successfully", () async {
//       final mockResponse = GeneralQuizzesListEntity(data: [], meta: null);

//       when(
//         () => mockGetProgramQuizzesUsingProgramIdUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Right(mockResponse));

//       await sut.getQuizzesUsingProgramId(programId: 1);

//       verify(
//         () => mockGetProgramQuizzesUsingProgramIdUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getProgramQuizzesUsingProgramIdLoader, false);
//       expect(sut.currentQuizzesPage, 2);
//     });

//     test("should handle error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () => mockGetProgramQuizzesUsingProgramIdUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Left(mockResponse));

//       await sut.getQuizzesUsingProgramId(programId: 1);

//       verify(
//         () => mockGetProgramQuizzesUsingProgramIdUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getProgramQuizzesUsingProgramIdLoader, false);
//     });
//   });

//   group("getSessionAssignments", () {
//     test("should load assignments successfully", () async {
//       final mockResponse = GeneralAssignmentsListEntity(data: [], meta: null);

//       when(
//         () => mockGetSessionAssignmetsUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Right(mockResponse));

//       await sut.getSessionAssignments(sessionId: 1);

//       verify(
//         () => mockGetSessionAssignmetsUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getSessionAssignmentsLoader, false);
//       expect(sut.currentAssignmentsPage, 2);
//     });

//     test("should handle error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () => mockGetSessionAssignmetsUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Left(mockResponse));

//       await sut.getSessionAssignments(sessionId: 1);

//       verify(
//         () => mockGetSessionAssignmetsUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getSessionAssignmentsLoader, false);
//     });
//   });

//   group("getSessionReports", () {
//     test("should load reports successfully", () async {
//       final mockResponse = GeneralReportsEntity(data: [], meta: null);

//       when(
//         () => mockGetSessionReportsUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Right(mockResponse));

//       await sut.getSessionReports(sessionId: 1);

//       verify(
//         () => mockGetSessionReportsUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getSessionReportsLoader, false);
//       expect(sut.currentReportsPage, 2);
//     });

//     test("should handle error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () => mockGetSessionReportsUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Left(mockResponse));

//       await sut.getSessionReports(sessionId: 1);

//       verify(
//         () => mockGetSessionReportsUsecase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getSessionReportsLoader, false);
//     });
//   });

//   group("getUserFeedBack", () {
//     test("should load feedback successfully", () async {
//       final mockResponse = GeneralFeedbacksListEntities(data: [], meta: null);

//       when(
//         () =>
//             mockGetUserFeedbackUsecase.call(parameter: any(named: 'parameter')),
//       ).thenAnswer((_) async => Right(mockResponse));

//       await sut.getUserFeedBack(1);

//       verify(
//         () =>
//             mockGetUserFeedbackUsecase.call(parameter: any(named: 'parameter')),
//       ).called(1);
//       expect(sut.getFeedbackLoader, false);
//       expect(sut.currentFeedbackPage, 2);
//     });

//     test("should handle error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () =>
//             mockGetUserFeedbackUsecase.call(parameter: any(named: 'parameter')),
//       ).thenAnswer((_) async => Left(mockResponse));

//       await sut.getUserFeedBack(1);

//       verify(
//         () =>
//             mockGetUserFeedbackUsecase.call(parameter: any(named: 'parameter')),
//       ).called(1);
//       expect(sut.getFeedbackLoader, false);
//     });
//   });

//   group("getSessionDetails", () {
//     test("should load session details successfully", () async {
//       final mockResponse = GetSessionDetailsEntities(data: null);

//       when(
//         () => mockGetSessionDetailsUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Right(mockResponse));

//       await sut.getSessionDetails(sessionId: 1);

//       verify(
//         () => mockGetSessionDetailsUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getSessionDetailsLoading, false);
//     });

//     test("should handle error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () => mockGetSessionDetailsUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Left(mockResponse));

//       await sut.getSessionDetails(sessionId: 1);

//       verify(
//         () => mockGetSessionDetailsUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.getSessionDetailsLoading, false);
//     });
//   });

//   group("addSessionContentAfterSession", () {
//     test("should add content successfully", () async {
//       final mockResponse = NoReturnDataEntity(status: 200);

//       when(
//         () => mockAddMeetingSessionContentAfterSessionUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Right(mockResponse));

//       // Setup required data
//       sut.getSessionContentUsingSessionIdEntity =
//           GetSessionContentUsingSessionIdEntity(data: []);
//       sut.checkedContent = [false];

//       await sut.addSessionContentAfterSession(sessionId: "1", index: 0);

//       verify(
//         () => mockAddMeetingSessionContentAfterSessionUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.addSessionContentAfterSessionLoader, false);
//     });

//     test("should handle error state", () async {
//       final mockResponse = ServerFailure(message: "error occurred");

//       when(
//         () => mockAddMeetingSessionContentAfterSessionUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Left(mockResponse));

//       // Setup required data
//       sut.getSessionContentUsingSessionIdEntity =
//           GetSessionContentUsingSessionIdEntity(data: []);
//       sut.checkedContent = [false];

//       await sut.addSessionContentAfterSession(sessionId: "1", index: 0);

//       verify(
//         () => mockAddMeetingSessionContentAfterSessionUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).called(1);
//       expect(sut.addSessionContentAfterSessionLoader, false);
//       expect(sut.checkedContent[0], false);
//     });
//   });

//   group("Games filtering", () {
//     test("selectCategory should update selectedCategory", () {
//       final category = GamesModel();
//       sut.selectCategory(category);
//       expect(sut.selectedCategory, category);
//     });

//     test("clearFilter should clear selectedCategory", () {
//       final category = GamesModel();
//       sut.selectCategory(category);
//       sut.clearFilter();
//       expect(sut.selectedCategory, null);
//     });

//     test("filteredGames should return all games when no category selected", () {
//       sut.getGamesEntity = GetGamesEntity(
//         data: [GamesDatumModel(), GamesDatumModel()],
//       );
//       expect(sut.filteredGames.length, 2);
//     });

//     test("getCategoryById should return correct category", () {
//       sut.availableCategories = [GamesModel(), GamesModel()];
//       final category = sut.getCategoryById(1);
//       expect(category?.id, 1);
//       expect(category?.title, "Action");
//     });

//     test("getCategoryByTitle should return correct category", () {
//       sut.availableCategories = [GamesModel(), GamesModel()];
//       final category = sut.getCategoryByTitle("Action");
//       expect(category?.id, 1);
//       expect(category?.title, "Action");
//     });
//   });

//   group("Pagination", () {
//     test("hasMoreSessionContent should be true when there are more pages", () {
//       sut.hasMoreSessionContent = true;
//       expect(sut.hasMoreSessionContent, true);
//     });

//     test("currentSessionContentPage should increment after loading", () async {
//       final mockResponse = GetSessionContentUsingSessionIdEntity(
//         data: [],
//         meta: null,
//       );

//       when(
//         () => mockGetSessionContentUsingSessionIdUseCase.call(
//           parameter: any(named: 'parameter'),
//         ),
//       ).thenAnswer((_) async => Right(mockResponse));

//       expect(sut.currentSessionContentPage, 1);
//       await sut.getSessionContentUsingSessionId(sessionId: 1);
//       expect(sut.currentSessionContentPage, 2);
//     });
//   });
// }
