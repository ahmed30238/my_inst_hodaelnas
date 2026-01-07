import 'package:dartz/dartz.dart';
import 'package:eazifly/core/enums/chat_types.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/chat_model/get_messages_model.dart';
import 'package:eazifly/data/models/chat_model/get_old_chats_model.dart';
import 'package:eazifly/data/models/chat_model/send_messages_tojson.dart';
import 'package:eazifly/domain/entities/get_messages_entities.dart';
import 'package:eazifly/domain/entities/get_old_chats_entities.dart';
import 'package:eazifly/domain/use_cases/get_messages_usecase.dart';
import 'package:eazifly/domain/use_cases/get_old_chats_usecase.dart';
import 'package:eazifly/domain/use_cases/send_messages_usecase.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// Mocks
class MockGetMessagesUseCase extends Mock implements GetMessagesUsecase {}

class MockSendMessagesUsecase extends Mock implements SendMessagesUsecase {}

class MockGetOldChatsUsecase extends Mock implements GetOldChatsUsecase {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late ChatsCubit sut;
  late MockGetMessagesUseCase mockGetMessagesUseCase;
  late MockSendMessagesUsecase mockSendMessagesUsecase;
  late MockGetOldChatsUsecase mockGetOldChatsUsecase;

  setUp(() {
    mockGetMessagesUseCase = MockGetMessagesUseCase();
    mockSendMessagesUsecase = MockSendMessagesUsecase();
    mockGetOldChatsUsecase = MockGetOldChatsUsecase();

    sut = ChatsCubit(
      getMessagesUseCase: mockGetMessagesUseCase,
      sendMessagesUsecase: mockSendMessagesUsecase,
      getOldChatsUsecase: mockGetOldChatsUsecase,
    );

    // Register fallback values
    registerFallbackValue(GetOldChatsParameter(type: "", chatType: ""));
    registerFallbackValue(GetMessagesParameters(chatId: 0, offset: 0));
    registerFallbackValue(
      SendMessagesParameters(
        data: SendMessagesTojson(
          senderType: "",
          senderId: "",
          createdAt: "",
          file: "",
        ),
      ),
    );
  });

  tearDown(() {
    sut.close();
  });

  test("chats cubit initial values", () {
    expect(sut.isMessageNotEmpty, false);
    expect(sut.controller, null);
    expect(sut.messageController.text, isEmpty);
    expect(sut.tabs.length, 3);
    expect(sut.tabs[0], "الطلاب");
    expect(sut.tabs[1], "المجموعات");
    expect(sut.tabs[2], "خدمة العملاء");
    expect(sut.isRecording, false);
    expect(sut.isPlaying, false);
    expect(sut.recordPath, isEmpty);
    expect(sut.getOldChatsLoader, false);
    expect(sut.hasMore, true);
    expect(sut.uiMessages, isEmpty);
    expect(sut.clientsList, isEmpty);
    expect(sut.userList, isEmpty);
    expect(sut.image, null);
    expect(sut.groupChatId, null);
    expect(sut.currentStudent, null);
  });

  group("fillCurrentGroupChatId", () {
    test("should update groupChatId correctly", () {
      sut.fillCurrentGroupChatId("123");
      expect(sut.groupChatId, "123");
    });
  });

  group("clearCurrentStudent", () {
    test("should clear currentStudent", () {
      sut.currentStudent = GetOldChatsParticipantModel.fromJson({
        "id": 1,
        "name": "Test Student",
      });
      sut.clearCurrentStudent();
      expect(sut.currentStudent, null);
    });
  });

  group("initMessageListener", () {
    test("should initialize message listener correctly", () {
      sut.initMessageListener();
      expect(sut.isMessageNotEmpty, false);

      sut.messageController.text = "Hello";
      expect(sut.isMessageNotEmpty, true);

      sut.messageController.clear();
      expect(sut.isMessageNotEmpty, false);
    });
  });

  group("initController", () {
    testWidgets("should initialize tab controller correctly", (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) {
                sut.initController(tester);
                return Container();
              },
            ),
          ),
        ),
      );

      expect(sut.controller, isNotNull);
      expect(sut.controller!.length, 3);
      expect(sut.controller!.index, 0);
    });
  });

  group("getOldChats", () {
    final mockPrivateChat = GetOldChatsDatumModel.fromJson({
      "id": 1,
      "type": "private",
      "participant1": {"id": 1, "name": "Student 1", "type": "user"},
      "participant2": {"id": 2, "name": "Instructor", "type": "instructor"},
    });

    final mockGroupChat = GetOldChatsDatumModel.fromJson({
      "id": 2,
      "type": "group",
      "participant1": {"id": 3, "name": "Client", "type": "client"},
    });

    test("should return success state for private chats", () async {
      final mockResponse = GetOldChatsEntities(
        data: [mockPrivateChat],
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetOldChatsUsecase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getOldChats(specificChatType: ChatTypes.private);

      verify(
        () => mockGetOldChatsUsecase.call(parameter: any(named: 'parameter')),
      ).called(1);
      expect(sut.getOldChatsEntities, mockResponse);
      expect(sut.getOldChatsLoader, false);
    });

    test("should return error state", () async {
      final mockResponse = ServerFailure(message: "error occurred");

      when(
        () => mockGetOldChatsUsecase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Left(mockResponse));

      await sut.getOldChats(specificChatType: ChatTypes.private);

      verify(
        () => mockGetOldChatsUsecase.call(parameter: any(named: 'parameter')),
      ).called(1);
      expect(sut.getOldChatsLoader, false);
    });

    test("should handle loader states correctly", () async {
      final mockResponse = GetOldChatsEntities(
        data: [mockPrivateChat],
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetOldChatsUsecase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(mockResponse));

      expect(sut.getOldChatsLoader, false);
      final future = sut.getOldChats(specificChatType: ChatTypes.private);
      expect(sut.getOldChatsLoader, true);
      await future;
      expect(sut.getOldChatsLoader, false);
    });

    test("should populate userList correctly for private chats", () async {
      final mockResponse = GetOldChatsEntities(
        data: [mockPrivateChat],
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetOldChatsUsecase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getOldChats(specificChatType: ChatTypes.private);

      expect(sut.userList.length, 1);
      expect(sut.userList.first.type, "private");
    });

    test("should populate clientsList correctly for group chats", () async {
      final mockResponse = GetOldChatsEntities(
        data: [mockGroupChat],
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetOldChatsUsecase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getOldChats(specificChatType: ChatTypes.group);

      expect(sut.clientsList.length, 1);
      expect(sut.clientsList.first.type, "group");
    });
  });

  group("getMessages", () {
    final mockMessage = GetMessagesDatumModel.fromJson({
      "id": 1,
      "message": "Hello",
      "sender_id": "1",
      "receiver_id": "2",
      "created_at": "2024-01-01T00:00:00Z",
    });

    test("should load messages successfully on initial load", () async {
      final mockResponse = GetMessagesEntities(
        data: [mockMessage],
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetMessagesUseCase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getMessages(chatId: "1", isInitial: true);

      verify(
        () => mockGetMessagesUseCase.call(parameter: any(named: 'parameter')),
      ).called(1);
      expect(sut.uiMessages.length, 1);
      expect(sut.uiMessages.first.message.message, "Hello");
    });

    test("should handle error state", () async {
      final mockResponse = ServerFailure(message: "error occurred");

      when(
        () => mockGetMessagesUseCase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Left(mockResponse));

      await sut.getMessages(chatId: "1", isInitial: true);

      verify(
        () => mockGetMessagesUseCase.call(parameter: any(named: 'parameter')),
      ).called(1);
    });

    test("should append messages on pagination", () async {
      final initialMessages = GetMessagesEntities(
        data: [mockMessage],
        status: 200,
        message: "Success",
      );

      final paginatedMessage = GetMessagesDatumModel.fromJson({
        "id": 2,
        "message": "World",
        "sender_id": "1",
        "receiver_id": "2",
        "created_at": "2024-01-01T00:01:00Z",
      });

      final paginatedMessages = GetMessagesEntities(
        data: [paginatedMessage],
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetMessagesUseCase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(initialMessages));

      await sut.getMessages(chatId: "1", isInitial: true);
      expect(sut.uiMessages.length, 1);

      when(
        () => mockGetMessagesUseCase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(paginatedMessages));

      await sut.getMessages(chatId: "1", isInitial: false);
      expect(sut.uiMessages.length, 2);
    });

    test("should clear messages on initial load", () async {
      final mockResponse = GetMessagesEntities(
        data: [mockMessage],
        status: 200,
        message: "Success",
      );

      sut.uiMessages.add(MessageUIModel(message: mockMessage));
      expect(sut.uiMessages.length, 1);

      when(
        () => mockGetMessagesUseCase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(mockResponse));

      await sut.getMessages(chatId: "1", isInitial: true);
      expect(sut.uiMessages.length, 1);
      expect(sut.uiMessages.first.message.id, 1);
    });

    test("should update hasMore flag correctly", () async {
      final fullPageMessages = GetMessagesEntities(
        data: List.generate(
          20,
          (index) => GetMessagesDatumModel.fromJson({
            "id": index,
            "message": "Message $index",
            "sender_id": "1",
            "receiver_id": "2",
            "created_at": "2024-01-01T00:00:00Z",
          }),
        ),
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetMessagesUseCase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(fullPageMessages));

      await sut.getMessages(chatId: "1", isInitial: true);
      expect(sut.hasMore, true);

      final partialPageMessages = GetMessagesEntities(
        data: List.generate(
          10,
          (index) => GetMessagesDatumModel.fromJson({
            "id": index + 20,
            "message": "Message ${index + 20}",
            "sender_id": "1",
            "receiver_id": "2",
            "created_at": "2024-01-01T00:00:00Z",
          }),
        ),
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetMessagesUseCase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(partialPageMessages));

      await sut.getMessages(chatId: "1", isInitial: false);
      expect(sut.hasMore, false);
    });
  });

  group("usersList and clientChatList", () {
    test("should filter users correctly", () {
      final privateChat = GetOldChatsDatumModel.fromJson({
        "id": 1,
        "type": "private",
        "participant1": {"id": 1, "name": "Student", "type": "user"},
        "participant2": {"id": 2, "name": "Instructor", "type": "instructor"},
      });

      final groupChat = GetOldChatsDatumModel.fromJson({
        "id": 2,
        "type": "group",
        "participant1": {"id": 3, "name": "Client", "type": "client"},
      });

      sut.getOldChatsEntities = GetOldChatsEntities(
        data: [privateChat, groupChat],
      );

      sut.usersList();
      expect(sut.userList.length, 1);
      expect(sut.userList.first.type, "private");
    });

    test("should filter clients correctly", () {
      final privateChat = GetOldChatsDatumModel.fromJson({
        "id": 1,
        "type": "private",
        "participant1": {"id": 1, "name": "Student", "type": "user"},
      });

      final groupChat = GetOldChatsDatumModel.fromJson({
        "id": 2,
        "type": "group",
        "participant1": {"id": 3, "name": "Client", "type": "client"},
      });

      sut.getOldChatsEntities = GetOldChatsEntities(
        data: [privateChat, groupChat],
      );

      sut.clientChatList();
      expect(sut.clientsList.length, 1);
      expect(sut.clientsList.first.type, "group");
    });

    test("isUserParticipant should return true for user participant", () {
      final chat = GetOldChatsDatumModel.fromJson({
        "id": 1,
        "type": "private",
        "participant1": {"id": 1, "name": "Student", "type": "user"},
      });

      expect(sut.isUserParticipant(chat), true);
    });

    test("isClientParticipant should return true for client participant", () {
      final chat = GetOldChatsDatumModel.fromJson({
        "id": 1,
        "type": "group",
        "participant1": {"id": 1, "name": "Client", "type": "client"},
      });

      expect(sut.isClientParticipant(chat), true);
    });
  });

  group("fillCurrentStudent", () {
    test("should fill current student from old chats", () async {
      final mockChat = GetOldChatsDatumModel.fromJson({
        "id": 1,
        "type": "private",
        "participant1": {
          "id": 1,
          "name": "Student",
          "image": "image.jpg",
          "type": "user",
        },
        "participant2": {"id": 2, "name": "Instructor", "type": "instructor"},
      });

      final mockResponse = GetOldChatsEntities(
        data: [mockChat],
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetOldChatsUsecase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(mockResponse));

      sut.fillCurrentStudent(1, name: "Student", id: "1");

      expect(sut.currentStudent, isNotNull);
      expect(sut.currentStudent?.name, "Student");
      expect(sut.currentStudent?.type, "user");
    });

    test("should create current student when chat not found", () async {
      final mockResponse = GetOldChatsEntities(
        data: [],
        status: 200,
        message: "Success",
      );

      when(
        () => mockGetOldChatsUsecase.call(parameter: any(named: 'parameter')),
      ).thenAnswer((_) async => Right(mockResponse));

      sut.fillCurrentStudent(999, name: "New Student", id: "999", type: "user");

      expect(sut.currentStudent, isNotNull);
      expect(sut.currentStudent?.name, "New Student");
      expect(sut.currentStudent?.id, "999");
    });
  });

  group("MessageUIModel", () {
    test("should create MessageUIModel correctly", () {
      final message = GetMessagesDatumModel.fromJson({
        "id": 1,
        "message": "Test",
        "sender_id": "1",
        "receiver_id": "2",
        "created_at": "2024-01-01T00:00:00Z",
      });

      final uiModel = MessageUIModel(message: message);

      expect(uiModel.message, message);
      expect(uiModel.isSending, false);
      expect(uiModel.isFailed, false);
      expect(uiModel.messageType, null);
    });

    test("should copy MessageUIModel with new values", () {
      final message = GetMessagesDatumModel.fromJson({
        "id": 1,
        "message": "Test",
        "sender_id": "1",
        "receiver_id": "2",
        "created_at": "2024-01-01T00:00:00Z",
      });

      final uiModel = MessageUIModel(message: message);
      final copied = uiModel.copyWith(isSending: true, messageType: "text");

      expect(copied.message, message);
      expect(copied.isSending, true);
      expect(copied.isFailed, false);
      expect(copied.messageType, "text");
    });
  });

  group("initScrollController", () {
    test("should initialize scroll controller", () {
      sut.initScrollController("1");
      expect(sut.scrollController, isNotNull);
    });
  });
}
