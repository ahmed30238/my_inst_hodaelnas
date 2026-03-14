# هدى للناس معلم (Eazifly) - Instructor Mobile App

> Production-Grade Documentation for Professional Engineering Teams

---

## Table of Contents

1. [Overview](#1-overview)
2. [Architecture](#2-architecture)
3. [Project Structure](#3-project-structure)
4. [Core Components Deep Dive](#4-core-components-deep-dive)
5. [State Management](#5-state-management)
6. [Navigation System](#6-navigation-system)
7. [API & Data Layer](#7-api--data-layer)
8. [UI Components & Design System](#8-ui-components--design-system)
9. [Environment Setup](#9-environment-setup)
10. [Running & Building](#10-running--building)
11. [Adding New Features](#11-adding-new-features)
12. [Developer Onboarding](#12-developer-onboarding)
13. [Code Quality Standards](#13-code-quality-standards)
14. [Troubleshooting](#14-troubleshooting)

---

## 1. Overview

### 1.1 What the App Does

**هدى للناس معلم (HodaElnas Instructor)** is a comprehensive Flutter-based mobile application designed for educational instructors to manage their teaching operations. It provides a complete ecosystem for:

| Category | Features |
|----------|----------|
| **Session Management** | Schedule, start, complete, cancel sessions; session content delivery |
| **Student Management** | View profiles, track assignments, monitor progress |
| **Quiz System** | Create quizzes, manage questions, assign to students, view results |
| **Programs** | Browse educational programs, program details, integrated quizzes |
| **Communication** | Real-time chat with text and voice messages |
| **Scheduling** | Set availability, manage working schedules |
| **Financial** | Payment methods, withdrawal requests, transaction history |
| **Notifications** | Firebase push notifications, in-app alerts |
| **Analytics** | Session reports, student reports, quiz performance |
| **Voice Features** | Voice message recording and playback |

### 1.2 App Information

| Property | Value |
|----------|-------|
| **App Name** | هدى للناس معلم (Huda for People, a Teacher) |
| **Package Name** | `com.example.HodaElnasInstructor` |
| **Version** | `2.2.7+20` |
| **Platforms** | Android & iOS |
| **API Base URL** | `https://hudaelnas.eazifly.com/api` |
| **Min SDK** | Android 21 (Lollipop) / iOS 12.0 |

---

## 2. Architecture

### 2.1 Clean Architecture Overview

This project follows **Clean Architecture** (also known as Domain-Driven Design) with strict layer separation. Each layer has specific responsibilities and dependencies point inward only.

```
┌─────────────────────────────────────────────────────────────────────┐
│                         PRESENTATION LAYER                          │
│  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  │
│  │     Views       │  │    Cubits       │  │    Widgets      │  │
│  │  (UI Screens)   │  │  (State Mgmt)   │  │  (Reusable UI)  │  │
│  └────────┬────────┘  └────────┬────────┘  └────────┬────────┘  │
└───────────┼─────────────────────┼─────────────────────┼──────────┘
            │                     │                     │
            ▼                     ▼                     ▼
┌─────────────────────────────────────────────────────────────────────┐
│                         DOMAIN LAYER                                │
│  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  │
│  │    Entities     │  │   Use Cases     │  │  Repo Interfaces│  │
│  │ (Pure Business  │  │  (Business      │  │  (Contracts)    │  │
│  │    Objects)     │  │   Logic)        │  │                  │  │
│  └────────┬────────┘  └────────┬────────┘  └────────┬────────┘  │
└───────────┼─────────────────────┼─────────────────────┼──────────┘
            │                     │                     │
            ▼                     ▼                     ▼
┌─────────────────────────────────────────────────────────────────────┐
│                          DATA LAYER                                 │
│  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  │
│  │   Models        │  │ Repository      │  │  Data Sources   │  │
│  │ (JSON/DTO)      │  │ Implementations │  │ (Remote/Local)  │  │
│  └────────┬────────┘  └────────┬────────┘  └────────┬────────┘  │
└───────────┼─────────────────────┼─────────────────────┼──────────┘
            │                     │                     │
            ▼                     ▼                     ▼
┌─────────────────────────────────────────────────────────────────────┐
│                          CORE LAYER                                 │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌────────┐ │
│  │ Network  │ │   Theme   │ │   DI     │ │  Routes   │ │  Utils │ │
│  │ (Dio)    │ │           │ │ (get_it) │ │          │ │        │ │
│  └──────────┘ └──────────┘ └──────────┘ └──────────┘ └────────┘ │
└─────────────────────────────────────────────────────────────────────┘
```

### 2.2 Dependency Rule

```
UI → Cubit → UseCase → RepositoryInterface → RepositoryImplementation → DataSource → API
```

- **Outer layers** can depend on **inner layers**
- **Inner layers** know nothing about **outer layers**
- **Dependencies flow inward** only

### 2.3 Key Architectural Patterns

| Pattern | Implementation | Purpose |
|---------|---------------|---------|
| **Clean Architecture** | Manual layer separation | Separation of concerns |
| **BLoC/Cubit** | `flutter_bloc` package | State management |
| **Repository Pattern** | Interface + Implementation | Data access abstraction |
| **Dependency Injection** | `get_it` package | Loose coupling |
| **Either Type** | `dartz` package | Functional error handling |

---

## 3. Project Structure

### 3.1 Directory Overview

```
lib/
├── app.dart                           # Main app widget with BLoC providers
├── main_production.dart               # Production entry point
├── main_development.dart              # Development entry point
├── firebase_options.dart              # Firebase platform configuration
│
├── core/                              # Cross-cutting concerns
│   ├── base_usecase/                  # Base use case with Either<Failure, T>
│   ├── component/                     # 40+ reusable widgets
│   ├── config/                        # Environment configurations
│   ├── enums/                        # App enumerations
│   ├── exceptions/                   # Custom exceptions
│   ├── extensions/                   # Dart extensions
│   ├── fire_base_helper/             # Firebase services
│   ├── general_failure/              # Failure classes
│   ├── helper_methods/               # Utility functions
│   ├── images/                       # Image assets
│   ├── lang/                         # Localization (i18n)
│   ├── network/                     # Dio HTTP client
│   ├── routes/                      # Navigation system
│   ├── service_locator/              # Dependency injection
│   ├── shorebird_code_push/          # OTA updates
│   └── theme/                        # Colors & text styles
│
├── data/                              # Data layer
│   ├── data_source/                   # Remote & local data sources
│   ├── models/                        # JSON-serializable models
│   └── repo/                          # Repository implementations
│
├── domain/                            # Domain layer
│   ├── base_repo/                     # Repository interfaces
│   ├── entities/                      # Business entities
│   └── use_cases/                     # Business logic use cases
│
└── presentation/                      # Presentation layer
    ├── controller/                     # BLoC/Cubit controllers (40+)
    └── view/                          # UI screens and widgets
```

### 3.2 Core Layer Structure (`lib/core/`)

The core layer provides infrastructure and shared utilities used throughout the application:

```
core/
├── base_usecase/
│   └── base_usecase.dart          # Generic use case with Either<Failure, T>
│
├── component/                      # Reusable UI widgets (40+)
│   ├── custom_appbar.dart         # Custom app bar
│   ├── custom_form_field.dart     # Text input field
│   ├── custom_elevated_btn.dart   # Primary button
│   ├── custom_drop_down.dart      # Dropdown selector
│   ├── custom_dialog.dart         # Alert dialog
│   ├── custom_checkbox.dart       # Custom checkbox
│   ├── avatar_image.dart          # User avatar
│   ├── home_appbar.dart           # Home screen app bar
│   ├── shimmer_widget.dart        # Loading shimmer
│   ├── loading_screen.dart        # Full loader
│   ├── voice_message_widget.dart  # Audio recording/playback
│   ├── generic_exam_body_widget.dart # Quiz display
│   └── ... (30+ more)
│
├── config/
│   ├── app_config.dart            # Base config (API URL, env)
│   ├── development_config.dart    # Dev environment
│   └── production_config.dart     # Production environment
│
├── network/
│   ├── api_constances.dart        # API base URL
│   ├── end_points.dart            # API endpoints
│   ├── networkcall.dart           # Dio wrapper
│   ├── error_message_model.dart   # Error handling
│   ├── handle_token.dart          # JWT token management
│   └── retry_interceptors.dart    # Retry logic
│
├── routes/
│   ├── paths.dart                 # Route constants
│   ├── router.dart                # onGenerateRoute handler
│   └── route_observer.dart        # Navigation observer
│
├── service_locator/
│   └── service_locator.dart        # All DI registrations
│
├── theme/
│   ├── colors/
│   │   └── main_colors.dart       # Primary/secondary colors
│   └── text_styles/
│       └── styles.dart             # Typography
│
└── lang/
    └── app_localizations.dart      # i18n delegate
```

### 3.3 Domain Layer Structure (`lib/domain/`)

```
domain/
├── base_repo/
│   └── repo.dart                  # Repository interface contract
│
├── entities/                       # Pure business objects (70+)
│   ├── login_entities.dart
│   ├── user_entities.dart
│   ├── session_entities.dart
│   ├── program_entities.dart
│   ├── quiz_entities.dart
│   ├── notification_entities.dart
│   ├── activities/
│   └── general_entities/
│
└── use_cases/                     # Business operations (70+)
    ├── login_usecase.dart
    ├── get_programs_usecase.dart
    ├── get_sessions_usecase.dart
    ├── post_quiz_usecase.dart
    └── ... (many more)
```

### 3.4 Data Layer Structure (`lib/data/`)

```
data/
├── data_source/
│   ├── remote_data_source.dart    # API calls via Dio
│   └── local_data_source.dart     # Local storage via GetStorage
│
├── models/                         # JSON serializable (60+)
│   ├── login_model.dart
│   ├── user_model.dart
│   ├── session_model.dart
│   └── ... (60+ more)
│
└── repo/
    └── repo_impl.dart              # Repository implementations
```

### 3.5 Presentation Layer Structure (`lib/presentation/`)

```
presentation/
├── controller/                     # BLoC/Cubit (40+ cubits)
│   ├── auth/
│   │   ├── login_cubit.dart
│   │   └── logout_cubit.dart
│   ├── home_page/
│   ├── lecture/
│   ├── lecture_report_controller/
│   ├── programs/
│   ├── students/
│   ├── chats/
│   ├── schedule/
│   ├── notification/
│   ├── language/
│   ├── layout/
│   ├── activities/
│   ├── create_new_test/
│   ├── financial/
│   └── settings/
│
└── view/                          # UI screens
    ├── splash_screen/
    ├── auth/
    ├── layout/
    ├── home_page/
    ├── lecture/
    ├── programs/
    ├── students/
    ├── chat/
    ├── schedule/
    ├── notification/
    ├── settings/
    ├── create_new_test/
    ├── financial_transaction/
    ├── statistics/
    ├── question_bank/
    └── code_push.dart
```

---

## 4. Core Components Deep Dive

### 4.1 Base Use Case

All use cases extend [`BaseUseCase<T, Parameter>`](lib/core/base_usecase/base_usecase.dart) which provides the Either pattern for error handling:

```dart
abstract class BaseUseCase<T, Parameter> {
  // Returns Either<Failure, T> - Left for failure, Right for success
  Future<Either<Failure, T>> call({required Parameter parameter});
}

// Marker class for use cases with no parameters
class NoParameter extends Equatable {
  @override
  List<Object?> get props => [];
}
```

**Why Either<Failure, T>?**

```dart
// Traditional try-catch (BAD for business logic)
try {
  final result = await api.getUser();
  return result;
} catch (e) {
  return e; // Lose type safety, hard to handle specific errors
}

// Either pattern (GOOD - explicit error handling)
final result = await getUserUseCase.call(parameter: userId);
result.fold(
  (failure) => emit(ErrorState(failure.message)),  // Handle failure
  (user) => emit(LoadedState(user)),                 // Handle success
);
```

### 4.2 Service Locator (Dependency Injection)

The app uses [`get_it`](lib/core/service_locator/service_locator.dart) for dependency injection:

```dart
// Registration pattern in service_locator.dart

// 1. Register data sources
sl.registerLazySingleton<RemoteDataSource>(
  () => RemoteDataSourceImpl(networkCall: sl()),
);

// 2. Register repositories (interface → implementation)
sl.registerLazySingleton<BaseRepo>(
  () => RepoImpl(remoteDataSource: sl()),
);

// 3. Register use cases
sl.registerLazySingleton(() => GetProgramsUseCase(repository: sl()));

// 4. Register cubits
sl.registerFactory(() => ProgramsCubit(getProgramsUseCase: sl()));

// Usage in widgets
final cubit = context.read<ProgramsCubit>();
// or
final useCase = sl<GetProgramsUseCase>();
```

### 4.3 Network Layer

The network layer is built on Dio with interceptors:

```dart
// Network call structure
class NetworkCall {
  final Dio _dio;

  Future<Either<Failure, T>> call<T>(
    String endpoint,
    String method, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dio.request<T>(
        endpoint,
        data: body,
        queryParameters: queryParams,
        options: Options(method: method),
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
```

---

## 5. State Management

### 5.1 BLoC vs Cubit

The app uses **Cubits** (simpler) for most state management:

```
┌─────────────────────────────────────────────────────────────┐
│                        BLOC                                 │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐     │
│  │   Events   │───▶│   Bloc     │───▶│   States    │     │
│  │  (Actions) │    │  (Logic)   │    │  (Output)   │     │
│  └─────────────┘    └─────────────┘    └─────────────┘     │
│                                                                  │
│  Example: Stream.fromIterable, add(Event())                    │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│                       CUBIT (Used)                          │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐     │
│  │  Methods   │───▶│   Cubit     │───▶│   States    │     │
│  │ (Functions)│    │  (State)    │    │  (Output)   │     │
│  └─────────────┘    └─────────────┘    └─────────────┘     │
│                                                                  │
│  Example: emit(State()), no add() needed                      │
└─────────────────────────────────────────────────────────────┘
```

### 5.2 Cubit Example

```dart
// State definition (immutable)
abstract class LectureReportState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LectureReportInitial extends LectureReportState {}
class LectureReportLoading extends LectureReportState {}

class LectureReportLoaded extends LectureReportState {
  final List<ReportEntity> reports;
  LectureReportLoaded({required this.reports});
  
  @override
  List<Object?> get props => [reports];
}

class LectureReportError extends LectureReportState {
  final String message;
  LectureReportError({required this.message});
  
  @override
  List<Object?> get props => [message];
}

// Cubit (state holder)
class LectureReportCubit extends Cubit<LectureReportState> {
  final GetSessionReportsUseCase getSessionReportsUseCase;
  final PostSessionReportUseCase postSessionReportUseCase;

  LectureReportCubit({
    required this.getSessionReportsUseCase,
    required this.postSessionReportUseCase,
  }) : super(LectureReportInitial());

  Future<void> getReports(String sessionId) async {
    emit(LectureReportLoading());
    
    final result = await getSessionReportsUseCase.call(sessionId: sessionId);
    
    result.fold(
      (failure) => emit(LectureReportError(failure.message)),
      (reports) => emit(LectureReportLoaded(reports: reports)),
    );
  }
}
```

### 5.3 Using Cubits in Views

```dart
class LectureReportView extends StatelessWidget {
  const LectureReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.read<LectureReportCubit>()..getReports(sessionId),
      child: Scaffold(
        appBar: AppBar(title: const Text('Reports')),
        body: BlocBuilder<LectureReportCubit, LectureReportState>(
          builder: (context, state) {
            if (state is LectureReportLoading) {
              return const LoadingScreen();
            }
            if (state is LectureReportError) {
              return ErrorWidget(message: state.message);
            }
            if (state is LectureReportLoaded) {
              return ListView.builder(
                itemCount: state.reports.length,
                itemBuilder: (context, index) => ReportCard(report: state.reports[index]),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
```

---

## 6. Navigation System

### 6.1 Navigation Architecture

The app uses custom navigation with `onGenerateRoute` (not GoRouter):

```
┌─────────────────────────────────────────────────────────────┐
│                    NAVIGATION FLOW                          │
│                                                             │
│  MaterialApp                                                │
│      │                                                      │
│      ├── navigatorKey: navKey (GlobalKey<NavigatorState>)  │
│      │                                                      │
│      ├── onGenerateRoute: AppRouter.onGenerateRoutes        │
│      │           │                                          │
│      │           ▼                                          │
│      │    RouteSettings                                     │
│      │           │                                          │
│      │           ▼                                          │
│      │    Switch on RoutePaths                              │
│      │           │                                          │
│      │           ▼                                          │
│      │    Return MaterialPageRoute                          │
│      │                                                      │
│      └── navigatorObservers: [RouteObserver]                │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 6.2 Route Definition

```dart
// lib/core/routes/paths.dart
class RoutePaths {
  // Auth
  static const String splashScreen = '/splash';
  static const String login = '/login';
  static const String changePassword = '/change-password';
  
  // Main
  static const String layoutPath = '/layout';
  static const String mainPage = '/main';
  
  // Features
  static const String programs = '/programs';
  static const String programDetails = '/programs/:id';
  static const String lectures = '/lectures';
  static const String lectureDetails = '/lectures/:id';
  static const String students = '/students';
  static const String chat = '/chat';
  static const String schedule = '/schedule';
  static const String settings = '/settings';
  // ... more routes
}
```

### 6.3 Route Handler

```dart
// lib/core/routes/router.dart
class AppRouter {
  static Route<dynamic> onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case RoutePaths.login:
        return MaterialPageRoute(
          builder: (_) => const LoginView(),
        );
        
      case RoutePaths.programDetails:
        final programId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ProgramDetailsView(programId: programId),
        );
        
      case RoutePaths.layoutPath:
        return MaterialPageRoute(
          builder: (_) => const LayoutView(),
        );
        
      default:
        return MaterialPageRoute(
          builder: (_) => const NotFoundView(),
        );
    }
  }
}
```

### 6.4 Navigation Usage

```dart
// Push navigation
Navigator.pushNamed(context, RoutePaths.programDetails, arguments: '123');

// Replace navigation (login → home, prevent back)
Navigator.pushReplacementNamed(context, RoutePaths.mainPage);

// Push and remove until (logout → login, clear stack)
Navigator.pushNamedAndRemoveUntil(
  context, 
  RoutePaths.login, 
  (route) => false,
);

// Get arguments
final args = ModalRoute.of(context)!.settings.arguments;
```

---

## 7. API & Data Layer

### 7.1 Repository Pattern

```
┌─────────────────────────────────────────────────────────────────────┐
│                    REPOSITORY PATTERN FLOW                         │
│                                                                     │
│   PRESENTATION                          DATA SOURCE                 │
│   ┌──────────────┐                      ┌──────────────┐           │
│   │    View      │                      │    Remote    │           │
│   │   (UI)       │                      │  (API/Dio)   │           │
│   └──────┬───────┘                      └──────┬───────┘           │
│          │                                       │                   │
│          ▼                                       ▼                   │
│   ┌──────────────┐                      ┌──────────────┐           │
│   │    Cubit     │                      │    Model     │           │
│   │              │                      │  (JSON DTO)  │           │
│   └──────┬───────┘                      └──────────────┘           │
│          │                                                       │
│          ▼                                                       │
│   ┌──────────────┐                      ┌──────────────┐           │
│   │  Use Case    │─────────────────────▶│ Repository   │           │
│   │              │    calls             │  Interface   │           │
│   └──────────────┘                      └──────┬───────┘           │
│                                                 │                   │
│                                                 ▼                   │
│                                         ┌──────────────┐           │
│                                         │  Repository  │           │
│                                         │  Impl        │           │
│                                         └──────────────┘           │
└─────────────────────────────────────────────────────────────────────┘
```

### 7.2 API Endpoints Structure

```dart
// lib/core/network/end_points.dart
class EndPoints {
  // Auth
  static const String login = 'login';
  static const String logout = 'logout';
  static const String refreshToken = 'refresh-token';
  
  // Programs
  static const String programs = 'programs';
  static const String programDetails = 'programs/{id}';
  static const String programQuizzes = 'programs/{id}/quizzes';
  
  // Sessions
  static const String sessions = 'sessions';
  static const String sessionDetails = 'sessions/{id}';
  static const String sessionReports = 'sessions/{id}/reports';
  
  // Students
  static const String students = 'students';
  static const String studentAssignments = 'students/{id}/assignments';
  
  // Chat
  static const String chats = 'chats';
  static const String messages = 'chats/{id}/messages';
  static const String sendMessage = 'chats/{id}/messages';
  
  // Notifications
  static const String notifications = 'notifications';
  static const String readNotification = 'notifications/{id}/read';
  
  // Schedule
  static const String availability = 'availability';
  static const String setAvailability = 'availability';
}
```

### 7.3 Data Flow Example

```dart
// 1. ENTITY (Domain) - Pure business object
class ProgramEntity {
  final int id;
  final String name;
  final String description;
  final String imageUrl;
  final List<QuizEntity> quizzes;
}

// 2. MODEL (Data) - JSON serializable
@JsonSerializable()
class ProgramModel extends ProgramEntity {
  const ProgramModel({
    required super.id,
    required super.name,
    required super.description,
    required super.imageUrl,
    super.quizzes,
  });
  
  factory ProgramModel.fromJson(Map<String, dynamic> json) =>
      _$ProgramModelFromJson(json);
}

// 3. REPOSITORY INTERFACE (Domain)
abstract class BaseRepo {
  Future<Either<Failure, List<ProgramEntity>>> getPrograms();
  Future<Either<Failure, ProgramEntity>> getProgramById(String id);
}

// 4. REPOSITORY IMPLEMENTATION (Data)
class RepoImpl implements BaseRepo {
  final RemoteDataSource remoteDataSource;
  
  @override
  Future<Either<Failure, List<ProgramEntity>>> getPrograms() async {
    try {
      final result = await remoteDataSource.getPrograms();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

// 5. USE CASE (Domain)
class GetProgramsUseCase extends BaseUseCase<List<ProgramEntity>, NoParameter> {
  final BaseRepo repository;
  
  GetProgramsUseCase({required this.repository});
  
  @override
  Future<Either<Failure, List<ProgramEntity>>> call({required NoParameter parameter}) async {
    return await repository.getPrograms();
  }
}

// 6. CUBIT (Presentation)
class ProgramsCubit extends Cubit<ProgramsState> {
  final GetProgramsUseCase getProgramsUseCase;
  
  ProgramsCubit({required this.getProgramsUseCase}) : super(ProgramsInitial());
  
  Future<void> loadPrograms() async {
    emit(ProgramsLoading());
    final result = await getProgramsUseCase.call(parameter: NoParameter());
    result.fold(
      (failure) => emit(ProgramsError(failure.message)),
      (programs) => emit(ProgramsLoaded(programs: programs)),
    );
  }
}
```

---

## 8. UI Components & Design System

### 8.1 Reusable Widgets

The app provides 40+ reusable widgets in [`lib/core/component/`](lib/core/component/):

| Category | Widgets |
|----------|---------|
| **Inputs** | `CustomFormField`, `CustomDropDown`, `PrefixSearchFormField` |
| **Buttons** | `CustomElevatedBtn`, `CustomContainerButton`, `UnderListContainerBtn` |
| **Display** | `AvatarImage`, `NestedAvatarContainer`, `ImageContainer` |
| **Feedback** | `ShimmerWidget`, `LoadingScreen`, `DelightfulToast`, `AnimatedLoader` |
| **App Bar** | `CustomAppbar`, `HomeAppbar`, `AccountDataAppbar` |
| **Quiz** | `GenericExamBodyWidget`, `MultipleChoiceAreaWidget`, `EssayQuestionArea` |
| **Chat** | `VoiceMessageWidget` |
| **Lists** | `QuestionAnSolContainer`, `StatsArea`, `TeacherProgramContainer` |

### 8.2 Using Custom Widgets

```dart
// Custom Form Field
CustomFormField(
  controller: emailController,
  hintText: 'Enter your email',
  prefixIcon: Icons.email_outlined,
  keyboardType: TextInputType.emailAddress,
  validator: (value) {
    if (value?.isEmpty ?? true) return 'Email is required';
    if (!value!.contains('@')) return 'Invalid email';
    return null;
  },
)

// Custom Button with Loading State
CustomElevatedBtn(
  text: 'Submit',
  onPressed: () => _submit(),
  isLoading: isSubmitting,
  width: double.infinity,
  height: 50,
)

// Custom Dropdown
CustomDropDown<T>(
  items: items,
  onChanged: (value) => selectedValue = value,
  hint: 'Select an item',
  validator: (value) => value == null ? 'Required' : null,
)
```

### 8.3 Theme System

```dart
// Colors - lib/core/theme/colors/main_colors.dart
class MainColors {
  // Primary
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF5A52E0);
  static const Color primaryLight = Color(0xFF8B84FF);
  
  // Secondary
  static const Color secondary = Color(0xFFFF6B6B);
  static const Color secondaryDark = Color(0xFFE05A5A);
  
  // Surface
  static const Color surface1 = Color(0xFFFFFFFF);
  static const Color surface2 = Color(0xFFF5F5F5);
  
  // Text
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textHint = Color(0xFF999999);
  
  // Status
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFF9800);
}

// Text Styles - lib/core/theme/text_styles/styles.dart
class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: MainColors.textPrimary,
  );
  
  static const TextStyle heading2 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: MainColors.textPrimary,
  );
  
  static const TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: MainColors.textPrimary,
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: MainColors.textSecondary,
  );
}
```

### 8.4 Responsive Design

The app uses `flutter_screenutil` for responsive design:

```dart
// In app.dart
ScreenUtilInit(
  designSize: const Size(375, 812), // iPhone X design size
  useInheritedMediaQuery: true,
  builder: (context, child) => MaterialApp(...),
)

// Usage - all dimensions use design size as reference
Container(
  width: 100.w,   // 100px at design size, scaled for actual screen
  height: 50.h,   // 50px at design size
  padding: EdgeInsets.all(16.sp),  // scales font size
)

// Font sizes - use sp for responsive text
Text(
  'Hello',
  style: TextStyle(fontSize: 16.sp),
)
```

---

## 9. Environment Setup

### 9.1 Prerequisites

| Requirement | Version | Verification Command |
|-------------|---------|---------------------|
| Flutter SDK | 3.8.0+ | `flutter --version` |
| Dart SDK | 3.8.0+ | `dart --version` |
| Android SDK | API 21+ | Check Android Studio |
| Xcode | 14.0+ | `xcodebuild --version` (macOS) |
| Node.js | 18+ | `node --version` (for Firebase CLI) |

### 9.2 Initial Setup

```bash
# 1. Clone repository
git clone <repository-url>
cd hodaelnas-mobile-

# 2. Install Flutter dependencies
flutter pub get

# 3. Generate code (for json_serializable)
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Verify setup
flutter doctor
```

### 9.3 Firebase Setup

```bash
# 1. Install Firebase CLI
npm install -g firebase-tools

# 2. Login to Firebase
firebase login

# 3. Create Firebase project
firebase projects:create

# 4. Add Android app
firebase apps:create android com.example.HodaElnasInstructor

# 5. Download google-services.json
firebase apps:sdkconfig android --out android/app/google-services.json

# 6. Add iOS app (macOS only)
firebase apps:create ios
firebase apps:sdkconfig ios --out ios/Runner/GoogleService-Info.plist
```

### 9.4 Environment Configuration

```dart
// lib/core/config/app_config.dart
class AppConfig {
  String apiBaseUrl = "https://hudaelnas.eazifly.com/api";
  bool isProduction = true;
  
  static AppConfig? _instance;
  static AppConfig get instance => _instance ??= AppConfig();
}

// lib/core/config/development_config.dart
AppConfig getDevelopmentConfig() {
  return AppConfig()
    ..apiBaseUrl = "https://test.eazifly.com/api"
    ..isProduction = false;
}

// lib/core/config/production_config.dart  
AppConfig getProductionConfig() {
  return AppConfig()
    ..apiBaseUrl = "https://hudaelnas.eazifly.com/api"
    ..isProduction = true;
}
```

### 9.5 Shorebird Setup (Code Push)

```bash
# 1. Install Shorebird
dart pub global activate shorebird

# 2. Initialize
shorebird init

# 3. Run to verify
shorebird doctor
```

---

## 10. Running & Building

### 10.1 Development Commands

```bash
# Run in debug mode
flutter run

# Run on specific device
flutter run -d <device-id>

# List available devices
flutter devices

# Run with hot reload
flutter run --hot

# Run in profile mode (for performance analysis)
flutter run --profile
```

### 10.2 Build Commands

```bash
# Android
flutter build apk --debug           # Debug APK
flutter build apk --release         # Release APK
flutter build appbundle             # Android App Bundle

# iOS (macOS only)
flutter build ios --simulator       # Simulator build
flutter build ios --release         # App Store build

# Output locations
# Android: build/app/outputs/flutter-apk/
# iOS: build/ios/iphoneos/
```

### 10.3 Build Configuration

```yaml
# pubspec.yaml
version: 2.2.7+20  # major.minor.patch+build

# android/app/build.gradle
android {
    defaultConfig {
        versionCode 20
        versionName "2.2.7"
        minSdkVersion 21
    }
}
```

---

## 11. Adding New Features

### Step-by-Step Guide: Adding "Achievements" Feature

This section provides a complete walkthrough for adding a new feature module to the project.

#### Step 1: Create Domain Entity

**File:** `lib/domain/entities/achievement_entity.dart`

```dart
import 'package:equatable/equatable.dart';

/// Achievement entity - represents a user achievement in the domain layer
/// This is a pure Dart class with no framework dependencies
class AchievementEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime earnedAt;
  final String iconUrl;
  final AchievementType type;

  const AchievementEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.earnedAt,
    required this.iconUrl,
    required this.type,
  });

  @override
  List<Object?> get props => [id, title, description, earnedAt, iconUrl, type];
}

enum AchievementType {
  sessionCompleted,
  quizPerfect,
  streakMilestone,
  studentMilestone,
}
```

#### Step 2: Create Data Model

**File:** `lib/data/models/achievement_model.dart`

```dart
import 'package:json_annotation/json_annotation.dart';
import 'package:eazifly/domain/entities/achievement_entity.dart';

part 'achievement_model.g.dart';

/// Achievement model - JSON serializable data transfer object
/// Extends AchievementEntity to inherit business properties
@JsonSerializable()
class AchievementModel extends AchievementEntity {
  const AchievementModel({
    required super.id,
    required super.title,
    required super.description,
    required super.earnedAt,
    required super.iconUrl,
    required super.type,
  });

  factory AchievementModel.fromJson(Map<String, dynamic> json) =>
      _$AchievementModelFromJson(json);

  Map<String, dynamic> toJson() => _$AchievementModelToJson(this);
  
  // Convert from entity to model
  factory AchievementModel.fromEntity(AchievementEntity entity) =>
      AchievementModel(
        id: entity.id,
        title: entity.title,
        description: entity.description,
        earnedAt: entity.earnedAt,
        iconUrl: entity.iconUrl,
        type: entity.type,
      );
}
```

#### Step 3: Add Endpoint

**File:** `lib/core/network/end_points.dart`

```dart
class EndPoints {
  // Achievement endpoints
  static const String achievements = 'achievements';
  static String achievementDetails(String id) => 'achievements/$id';
}
```

#### Step 4: Add to Remote Data Source

**File:** `lib/data/data_source/remote_data_source.dart`

```dart
abstract class RemoteDataSource {
  // ... existing methods
  Future<List<AchievementModel>> getAchievements();
  Future<AchievementModel> getAchievementById(String id);
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final NetworkCall networkCall;
  
  RemoteDataSourceImpl({required this.networkCall});
  
  @override
  Future<List<AchievementModel>> getAchievements() async {
    final result = await networkCall.call<List<AchievementModel>>(
      EndPoints.achievements,
      'GET',
    );
    return result.fold((failure) => throw failure, (data) => data);
  }
  
  @override
  Future<AchievementModel> getAchievementById(String id) async {
    final result = await networkCall.call<AchievementModel>(
      EndPoints.achievementDetails(id),
      'GET',
    );
    return result.fold((failure) => throw failure, (data) => data);
  }
}
```

#### Step 5: Create Repository Interface

**File:** `lib/domain/base_repo/achievement_repo.dart`

```dart
import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/entities/achievement_entity.dart';

/// Repository interface - defines contract for data access
/// Implementation is in data layer
abstract class AchievementRepo {
  /// Get all achievements for current user
  Future<Either<Failure, List<AchievementEntity>>> getAchievements();
  
  /// Get specific achievement by ID
  Future<Either<Failure, AchievementEntity>> getAchievementById(String id);
}
```

#### Step 6: Implement Repository

**File:** `lib/data/repo/achievement_repo_impl.dart`

```dart
import 'package:eazifly/data/data_source/remote_data_source.dart';
import 'package:eazifly/domain/base_repo/achievement_repo.dart';
import 'package:eazifly/domain/entities/achievement_entity.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:dartz/dartz.dart';

class AchievementRepoImpl implements AchievementRepo {
  final RemoteDataSource remoteDataSource;

  AchievementRepoImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<AchievementEntity>>> getAchievements() async {
    try {
      final result = await remoteDataSource.getAchievements();
      return Right(result);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AchievementEntity>> getAchievementById(String id) async {
    try {
      final result = await remoteDataSource.getAchievementById(id);
      return Right(result);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
```

#### Step 7: Create Use Case

**File:** `lib/domain/use_cases/get_achievements_usecase.dart`

```dart
import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/achievement_repo.dart';
import 'package:eazifly/domain/entities/achievement_entity.dart';

/// Use case for getting all achievements
/// Extends BaseUseCase with Either<Failure, T> return type
class GetAchievementsUseCase extends BaseUseCase<List<AchievementEntity>, NoParameter> {
  final AchievementRepo repository;

  GetAchievementsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<AchievementEntity>>> call({required NoParameter parameter}) async {
    return await repository.getAchievements();
  }
}
```

#### Step 8: Register in Service Locator

**File:** `lib/core/service_locator/service_locator.dart`

```dart
// Add imports
import 'package:eazifly/domain/base_repo/achievement_repo.dart';
import 'package:eazifly/domain/use_cases/get_achievements_usecase.dart';
import 'package:eazifly/data/repo/achievement_repo_impl.dart';

// In init() method, register:
  
// Repository
sl.registerLazySingleton<AchievementRepo>(
  () => AchievementRepoImpl(remoteDataSource: sl()),
);

// Use Cases
sl.registerLazySingleton(() => GetAchievementsUseCase(repository: sl()));
```

#### Step 9: Create Cubit

**File:** `lib/presentation/controller/achievement/achievement_cubit.dart`

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:eazifly/domain/entities/achievement_entity.dart';
import 'package:eazifly/domain/use_cases/get_achievements_usecase.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';

// ============= STATES =============

abstract class AchievementState extends Equatable {
  const AchievementState();

  @override
  List<Object?> get props => [];
}

class AchievementInitial extends AchievementState {}

class AchievementLoading extends AchievementState {}

class AchievementLoaded extends AchievementState {
  final List<AchievementEntity> achievements;
  final int totalPoints;
  
  const AchievementLoaded({
    required this.achievements,
    required this.totalPoints,
  });
  
  @override
  List<Object?> get props => [achievements, totalPoints];
}

class AchievementError extends AchievementState {
  final String message;
  
  const AchievementError({required this.message});
  
  @override
  List<Object?> get props => [message];
}

// ============= CUBIT =============

class AchievementCubit extends Cubit<AchievementState> {
  final GetAchievementsUseCase getAchievementsUseCase;

  AchievementCubit({required this.getAchievementsUseCase}) 
      : super(AchievementInitial());

  Future<void> loadAchievements() async {
    emit(AchievementLoading());
    
    final result = await getAchievementsUseCase.call(parameter: NoParameter());
    
    result.fold(
      (failure) => emit(AchievementError(message: failure.message)),
      (achievements) {
        final totalPoints = achievements.fold<int>(
          0, 
          (sum, a) => sum + _calculatePoints(a.type)
        );
        emit(AchievementLoaded(
          achievements: achievements, 
          totalPoints: totalPoints,
        ));
      },
    );
  }
  
  int _calculatePoints(AchievementType type) {
    switch (type) {
      case AchievementType.sessionCompleted:
        return 10;
      case AchievementType.quizPerfect:
        return 25;
      case AchievementType.streakMilestone:
        return 50;
      case AchievementType.studentMilestone:
        return 30;
    }
  }
}
```

#### Step 10: Add Route

**File:** `lib/core/routes/paths.dart`

```dart
class RoutePaths {
  // ... existing paths
  static const String achievements = '/achievements';
}
```

**File:** `lib/core/routes/router.dart`

```dart
import 'package:eazifly/presentation/view/achievements/achievements_view.dart';

// In onGenerateRoutes switch:
case RoutePaths.achievements:
  return MaterialPageRoute(
    builder: (_) => const AchievementsView(),
  );
```

#### Step 11: Create View

**File:** `lib/presentation/view/achievements/achievements_view.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/component/loading_screen.dart';
import 'package:eazifly/presentation/controller/achievement/achievement_cubit.dart';

class AchievementsView extends StatelessWidget {
  const AchievementsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.read<AchievementCubit>()..loadAchievements(),
      child: Scaffold(
        appBar: const CustomAppbar(
          title: 'Achievements',
          showBackButton: true,
        ),
        body: BlocBuilder<AchievementCubit, AchievementState>(
          builder: (context, state) {
            if (state is AchievementLoading) {
              return const ShimmerWidget();
            }
            
            if (state is AchievementError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                    const SizedBox(height: 16),
                    Text(
                      state.message,
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<AchievementCubit>().loadAchievements(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            
            if (state is AchievementLoaded) {
              return Column(
                children: [
                  // Points header
                  Container(
                    padding: const EdgeInsets.all(20),
                    color: Theme.of(context).primaryColor,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 32),
                        const SizedBox(width: 12),
                        Text(
                          '${state.totalPoints} Points',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Achievements list
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.achievements.length,
                      itemBuilder: (context, index) {
                        final achievement = state.achievements[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(achievement.iconUrl),
                            ),
                            title: Text(achievement.title),
                            subtitle: Text(achievement.description),
                            trailing: Text(
                              _formatDate(achievement.earnedAt),
                              style: Theme.of(context).textTheme.caption,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            }
            
            return const SizedBox();
          },
        ),
      ),
    );
  }
  
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
```

#### Step 12: Register Cubit in App

**File:** `lib/app.dart`

```dart
import 'package:eazifly/presentation/controller/achievement/achievement_cubit.dart';

// In MultiBlocProvider:
BlocProvider(
  create: (context) => AchievementCubit(getAchievementsUseCase: sl()),
),
```

#### Step 13: Run Code Generation

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 12. Developer Onboarding

### 12.1 First Day Tasks

1. **Clone & Setup**
   ```bash
   git clone <repo-url>
   cd hodaelnas-mobile-
   flutter pub get
   flutter doctor
   ```

2. **Environment Configuration**
   - Get Firebase credentials from team lead
   - Add `google-services.json` to `android/app/`
   - Configure API endpoints in `lib/core/config/`

3. **Run the App**
   ```bash
   flutter run
   ```

4. **Explore Codebase**
   - Read [`lib/core/base_usecase/base_usecase.dart`](lib/core/base_usecase/base_usecase.dart)
   - Review [`lib/core/service_locator/service_locator.dart`](lib/core/service_locator/service_locator.dart)
   - Check existing cubit in [`lib/presentation/controller/lecture_report_controller/`](lib/presentation/controller/lecture_report_controller/)

### 12.2 Common Development Tasks

| Task | Location | Example |
|------|----------|---------|
| Add new API endpoint | `lib/core/network/end_points.dart` | Add `static const String newEndpoint = 'new/endpoint';` |
| Add new field to model | `lib/data/models/` | Add field + run build_runner |
| Create new screen | `lib/presentation/view/` | Create folder with `_view.dart` |
| Add new cubit | `lib/presentation/controller/` | Create folder with `_cubit.dart` |
| Add reusable widget | `lib/core/component/` | Create `custom_*.dart` |
| Add localization | `lib/core/lang/` | Add to ARB files |

### 12.3 Code Review Checklist

Before submitting PR, verify:

- [ ] Code follows naming conventions
- [ ] No hardcoded strings (use localization)
- [ ] Error handling implemented (Either pattern)
- [ ] Loading states handled in UI
- [ ] Dependencies registered in service locator
- [ ] Routes added to paths and router
- [ ] No unused imports
- [ ] `flutter analyze` passes with no errors

---

## 13. Code Quality Standards

### 13.1 Naming Conventions

| Type | Convention | Example |
|------|------------|---------|
| Files | snake_case | `login_view.dart`, `user_model.dart` |
| Classes | PascalCase | `class LoginCubit extends Cubit...` |
| Methods | camelCase | `void loadData() {}` |
| Variables | camelCase | `final userName = 'John';` |
| Constants | camelCase | `const apiUrl = '...';` |
| Enums | PascalCase | `enum UserRole { admin, instructor }` |

### 13.2 Architecture Rules

1. **Never import data layer in domain layer**
2. **Use Either<Failure, T> for all use cases**
3. **Register all dependencies in service locator**
4. **Keep widgets in core/component for reusability**
5. **Feature-specific widgets go in view folders**
6. **Always use Equatable for states and entities**

### 13.3 Import Order

```dart
// 1. Dart imports
import 'dart:async';

// 2. Flutter imports
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// 3. Package imports
import 'package:equatable/equatable.dart';
import 'package:dartz/dartz.dart';

// 4. Project imports - ordered by depth
import 'package:eazifly/core/...';
import 'package:eazifly/domain/...';
import 'package:eazifly/data/...';
import 'package:eazifly/presentation/...';
```

---

## 14. Troubleshooting

### 14.1 Common Issues

| Issue | Solution |
|-------|----------|
| `Null check operator used on null value` | Check if service locator registered properly |
| `No route defined` | Add route to paths.dart and router.dart |
| `JsonSerializable error` | Run `flutter pub run build_runner build` |
| `Firebase not initialized` | Check main_production.dart for Firebase.init() |
| `Circular dependency` | Check import order, use sl() for DI |
| `State not updating` | Make sure state extends Equatable properly |

### 14.2 Debugging Tips

```bash
# Check for issues
flutter analyze

# View network requests (long-press in debug)
# Uses requests_inspector package

# Check dependencies
flutter pub deps

# Clean and rebuild
flutter clean
flutter pub get
```

### 14.3 Useful Commands

```bash
# Full clean reinstall
flutter clean && flutter pub get && flutter pub run build_runner build

# Run with verbose output
flutter run -v

# Check device logs
adb logcat | grep flutter  # Android
```

---

## 📄 License

This project is private and proprietary. All rights reserved.

---

## 👥 Contributing

When contributing to this project:

1. Follow the code quality standards
2. Run `flutter analyze` before committing
3. Write meaningful commit messages
4. Create feature branches from `develop`
5. Request review from team lead
6. Squash commits before merging

---

## 📞 Support

For questions or issues:
- **Technical Lead**: 01030837974
- **Project Manager**: Ahmed Salama
- **Documentation**: This README + code comments
