import 'package:eazifly/core/component/loading_screen.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/routes/route_observer.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:eazifly/presentation/controller/activities/activities_cubit.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_cubit.dart';
import 'package:eazifly/presentation/controller/auth/login/login_cubit.dart';
import 'package:eazifly/presentation/controller/cancelation_requests/cancelation_requests_cubit.dart';
import 'package:eazifly/presentation/controller/change_password/change_password_cubit.dart';
import 'package:eazifly/presentation/controller/create_new_delivery/createnewdelivery_cubit.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_cubit.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
import 'package:eazifly/presentation/controller/notification/notification_cubit.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_cubit.dart';
import 'package:eazifly/presentation/controller/settings/accountdata_cubit.dart';
import 'package:eazifly/presentation/controller/statistics/statistics_cubit.dart';
import 'package:eazifly/presentation/controller/student_data_controller/student_data_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/controller/students_preferences/student_preferences_cubit.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/about_app/about_app.dart';
import 'package:eazifly/presentation/view/account_data/account_data_view.dart';
import 'package:eazifly/presentation/view/account_data/edit_profile_view/edit_profile_view.dart';
import 'package:eazifly/presentation/view/add_new_hosts_view/add_new_host.dart';
import 'package:eazifly/presentation/view/add_new_hosts_view/host_links_screen/host_links_screen.dart';
import 'package:eazifly/presentation/view/auth/insert_phone_number/insert_phone_number.dart';
import 'package:eazifly/presentation/view/auth/login/login.dart';
import 'package:eazifly/presentation/view/cancelation_requests/cancelation_requests.dart';
import 'package:eazifly/presentation/view/change_password/change_password.dart';
import 'package:eazifly/presentation/view/chat/chats_view.dart';
import 'package:eazifly/presentation/view/chat/messages_screen/dm_view.dart';
import 'package:eazifly/presentation/view/create_new_delivery/create_new_delivery.dart';
import 'package:eazifly/presentation/view/create_new_test/create_new_test.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/create_test_from_begininng.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/question_specifications_screen/question_specifications_screen.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/create_test_from_qbank.dart';
import 'package:eazifly/presentation/view/financial_transaction/add_new_card/add_new_card.dart';
import 'package:eazifly/presentation/view/financial_transaction/financial_transaction.dart';
import 'package:eazifly/presentation/view/financial_transaction/my_visa_accounts_view/my_visa_accounts_screen.dart';
import 'package:eazifly/presentation/view/financial_transaction/transfer_bill/transfer_bill.dart';
import 'package:eazifly/presentation/view/financial_transaction/withdrawal_request_view/withdrawal_request_screen.dart';
import 'package:eazifly/presentation/view/improvement/improvement_view.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/student_data_view.dart';
import 'package:eazifly/presentation/view/layout/appointment/appointments_view.dart';
import 'package:eazifly/presentation/view/layout/home_notification_view.dart/home_notofication_view.dart';
import 'package:eazifly/presentation/view/layout/layout.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/choose_student_delivery.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/homework_evaluation_view.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/show_users_quiz_answers.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/the_exam_view.dart';
import 'package:eazifly/presentation/view/lecture/activities/flashcard_view/flashcard_view.dart';
import 'package:eazifly/presentation/view/lecture/activities/activities_media/activities_media_view.dart';
import 'package:eazifly/presentation/controller/lecture/media_cubit/media_cubit.dart';
import 'package:eazifly/presentation/view/lecture/joined_lecture_screen/joined_lecture_screen.dart';
import 'package:eazifly/presentation/view/lecture/lecture_details_view/lecture_details_view.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_details_view/lecture_report_details_view.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_view/lecture_report_view.dart';
import 'package:eazifly/presentation/view/lecture/lecture_view.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:eazifly/presentation/view/programs/program_details_view/program_details_view.dart';
import 'package:eazifly/presentation/view/programs/programs_view.dart';
import 'package:eazifly/presentation/view/programs/view_all_students/view_all_students.dart';
import 'package:eazifly/presentation/view/settings/settings.dart';
import 'package:eazifly/presentation/view/settings/student_preferences_edit/student_preferences_edit.dart';
import 'package:eazifly/presentation/view/splash_screen/splash_view.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/student_answer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/student_data_screen.dart';
import 'package:eazifly/presentation/view/students_view/students_view.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/edit_work_hours.dart';
import 'package:eazifly/presentation/view/working_schedule/working_schedule.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../presentation/controller/lecture/flash_card_cubit/flash_card_cubit.dart';
import '../../presentation/view/lecture/activities/activity_search_view/activity_search_view.dart';
import '../../presentation/view/lecture/activities/word_wall_view.dart';
import '../../presentation/view/lecture/lecture_report_details_view/inter_face.dart';
import '../../presentation/view/settings/student_preferences/student_preferences.dart';

final navKey = GlobalKey<NavigatorState>();
final CustomRouteObserver navigatorObservers = CustomRouteObserver();

class AppRouter {
  static Route<dynamic>? onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case RoutePaths.layoutPath:
        int? programId = settings.arguments as int? ?? -1;
        return createRoute(Layout(programId: programId), settings);
      case RoutePaths.insertPhoneNumPath:
        return createRoute(InsertPhoneNumber(), settings);
      case RoutePaths.loginPath:
        return createRoute(
          BlocProvider(
            create: (context) => LoginCubit(sl()),
            child: const Login(),
          ),
          settings,
        );
      case RoutePaths.settingsPath:
        return createRoute(SettingsView(), settings);
      case RoutePaths.addNewHosts:
        final cubit = settings.arguments as HostsCubit;
        return createRoute(
          BlocProvider.value(value: cubit, child: AddNewHost()),
          settings,
        );
      case RoutePaths.hostsLinkScreen:
        return createRoute(
          BlocProvider(
            create: (context) => HostsCubit(
              showAllHostsUseCase: sl(),
              addInstructorNewHostUseCase: sl(),
              getPendingLinksUseCase: sl(),
            ),
            child: HostsLinksScreen(),
          ),
          settings,
        );
      case RoutePaths.viewAllStudents:
        var arguments = settings.arguments as Map<String, dynamic>;
        var cubit = arguments["cubit"] as ProgramDetailsCubit;
        int programId = arguments["programId"] as int;
        return createRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider.value(value: cubit),
              BlocProvider(
                create: (context) => CreateNewTestCubit(
                  assignUsersToQuizUseCase: sl(),
                  getProgramUsersUseCase: sl(),
                  postQuizUseCase: sl(),
                  regenerateQuizUseCase: sl(),
                ),
              ),
            ],
            child: ViewAllStudents(programId: programId),
          ),

          settings,
        );
      case RoutePaths.editProfile:
        var cubit = settings.arguments as AccountDataCubit;
        return createRoute(
          BlocProvider.value(value: cubit, child: const EditProfile()),
          settings,
        );
      case RoutePaths.lectureReportDetailsView:
        var arguments = settings.arguments as Map<String, dynamic>;
        var cubit = arguments["cubit"] as ReportQuestionsProvider;
        var meetingSessionId = arguments["meetingSessionId"] as int;
        var reportForId = arguments["reportForId"] as int;
        var reportForType = arguments["reportForType"] as String;
        var reportMakerId = arguments["reportMakerId"] as int;
        var reportMakerType = arguments["reportMakerType"] as String;
        return createRoute(
          LectureReportDetailsView(
            cubit: cubit,
            meetingSessionId: meetingSessionId,
            reportForId: reportForId,
            reportForType: reportForType,
            reportMakerId: reportMakerId,
            reportMakerType: reportMakerType,
          ),
          settings,
        );
      case RoutePaths.createNewDeliveryPath:
        return createRoute(
          BlocProvider(
            create: (context) => CreatenewdeliveryCubit(
              // postSessionAssignmentUsecase: sl(),
              updateSessionAssignmentUsecase: sl(),
            ),
            child: const CreateNewDelivery(),
          ),
          settings,
        );
      case RoutePaths.accountDataPath:
        return createRoute(
          BlocProvider(
            create: (context) => AccountDataCubit(
              updateProfileUsecase: sl(),
              showInstructorProfileUseCase: sl(),
            ),
            child: const AccountData(),
          ),
          settings,
        );
      case RoutePaths.aboutAppPath:
        return createRoute(const AboutApp(), settings);
      case RoutePaths.changePassword:
        return createRoute(
          BlocProvider(
            create: (context) =>
                ChangePasswordCubit(changePasswordUsecase: sl()),
            child: const ChangePasswordView(),
          ),
          settings,
        );
      case RoutePaths.appointmentsPath:
        return createRoute(
          BlocProvider(
            create: (context) => AppointmentsCubit(getMySessionsUseCase: sl()),
            child: const AppointmentView(),
          ),
          settings,
        );
      case RoutePaths.financialTransactionPath:
        return createRoute(
          BlocProvider(
            create: (context) => FinancialTransactionsCubit(
              getAvailablePaymentMethodUsecase: sl(),
              getMyRequestsUsecase: sl(),
              postWithdrawRequestUsecase: sl(),
              assignPaymentMethodUsecase: sl(),
              getAssignedPaymentMethodUsecase: sl(),
              assignFavouritePaymentMethodUsecase: sl(),
              deleteAssignedPaymentMethodUsecase: sl(),
            ),
            child: const FinancialTransaction(),
          ),
          settings,
        );
      case RoutePaths.programsViewPath:
        return createRoute(const ProgramsView(), settings);
      case RoutePaths.studentPath:
        return createRoute(
          BlocProvider(
            create: (context) => StudentsCubit(
              getStudentAssignmentUsecase: sl(),
              getUserSessionUsecase: sl(),
              getMyStudentsUsecase: sl(),
              showUserProfileUsecase: sl(),
              getUserFeedbackUsecase: sl(),
              getUserQuizzesUsecase: sl(),
              makeFeedbackReadUsecase: sl(),
              getUserReportsUseCase: sl(),
              getReportQuestionsUseCase: sl(),
            ),
            child: const StudentsView(),
          ),
          settings,
        );
      case RoutePaths.studentDataScreenPath:
        var arguments = settings.arguments as Map<String, dynamic>;
        int programId = arguments["programId"] as int;
        int userId = arguments["userId"] as int;
        int userSubscriptionId = arguments["userSubscriptionId"] as int;
        return createRoute(
          BlocProvider(
            create: (context) => StudentsCubit(
              getMyStudentsUsecase: sl(),
              showUserProfileUsecase: sl(),
              getUserFeedbackUsecase: sl(),
              getUserSessionUsecase: sl(),
              getStudentAssignmentUsecase: sl(),
              getUserQuizzesUsecase: sl(),
              makeFeedbackReadUsecase: sl(),
              getUserReportsUseCase: sl(),
              getReportQuestionsUseCase: sl(),
            ),
            child: StudentDataScreen(
              programId: programId,
              userId: userId,
              userSubscriptionId: userSubscriptionId,
            ),
          ),
          settings,
        );
      case RoutePaths.notificationPath:
        return createRoute(
          BlocProvider(
            create: (context) => NotificationCubit(),
            child: const NotificationView(),
          ),
          settings,
        );
      case RoutePaths.improvementPath:
        return createRoute(const ImprovementScreen(), settings);
      case RoutePaths.programDetails:
        int programId = settings.arguments as int;
        return createRoute(
          BlocProvider(
            create: (context) => ProgramDetailsCubit(
              getProgramDetailsUsecase: sl(),
              getSessionsUsingProgramIdUseCase: sl(),
              getProgramQuizzesUsingProgramIdUsecase: sl(),
            ),
            child: ProgramDetailsView(programId: programId),
          ),
          settings,
        );
      case RoutePaths.chatsViewPath:
        return createRoute(
          BlocProvider(
            create: (context) => StudentsCubit(
              getMyStudentsUsecase: sl(),
              showUserProfileUsecase: sl(),
              getUserFeedbackUsecase: sl(),
              getUserSessionUsecase: sl(),
              getStudentAssignmentUsecase: sl(),
              getUserQuizzesUsecase: sl(),
              makeFeedbackReadUsecase: sl(),
              getUserReportsUseCase: sl(),
              getReportQuestionsUseCase: sl(),
            ),
            child: ChatsView(),
          ),
          settings,
        );
      case RoutePaths.statisticsPath:
        return createRoute(
          BlocProvider(
            create: (context) => StatisticsCubit(),
            child: const StatisticsScreen(),
          ),
          settings,
        );
      case RoutePaths.studenChosenAnswer:
        return createRoute(const StudentChosenAnswer(), settings);
      case RoutePaths.splashScreen:
        return createRoute(const SplashScreen(), settings);
      case RoutePaths.questionSpecificationsScreen:
        var cubit = settings.arguments as CreateTestFromBeginningCubit;
        return createRoute(
          BlocProvider.value(
            value: cubit,
            child: const QuestionSpecificationsScreen(),
          ),
          settings,
        );
      // case RoutePaths.questionBankPath:
      //   return createRoute(
      //     const QuestionBank(),
      //   );
      case RoutePaths.createNewTestPath:
        int programId = settings.arguments as int? ?? -1;
        return createRoute(
          BlocProvider(
            create: (context) => CreateNewTestCubit(
              assignUsersToQuizUseCase: sl(),
              getProgramUsersUseCase: sl(),
              postQuizUseCase: sl(),
              regenerateQuizUseCase: sl(),
            ),
            child: CreateNewTest(programId: programId),
          ),
          settings,
        );
      case RoutePaths.createTestFromBegininng:
        return createRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => CreateTestFromBeginningCubit(
                  postQuizWithNewQuestionUsecase: sl(),
                  postQuestionUseCase: sl(),
                  updateQuestionUseCase: sl(),
                ),
              ),
              BlocProvider(
                create: (context) => CreateNewTestCubit(
                  assignUsersToQuizUseCase: sl(),
                  getProgramUsersUseCase: sl(),
                  postQuizUseCase: sl(),
                  regenerateQuizUseCase: sl(),
                ),
              ),
            ],
            child: const CreateTestFromBeginning(),
          ),
          settings,
        );
      case RoutePaths.createTestFromQuestionsBank:
        var arguments = settings.arguments as Map<String, dynamic>;
        var cubit = arguments["cubit"] as CreateNewTestCubit;
        int? programId = arguments["programId"] as int? ?? -1;
        return createRoute(
          BlocProvider.value(
            value: cubit,
            child: CreateTestFromQuestionsBank(programId: programId),
          ),
          settings,
        );

      case RoutePaths.dmViewPath:
        var arguemtns = settings.arguments as Map<String, dynamic>;
        String? name = arguemtns["name"] as String? ?? "";
        String? image = arguemtns["image"] as String? ?? "";
        return createRoute(
          DmView(
            chatId: arguemtns['chatId'] as String,
            name: name,
            image: image,
          ),
          settings,
        );
      case RoutePaths.studentDataViewPath:
        var arguemtns = settings.arguments as Map<String, dynamic>;
        int programId = arguemtns["programId"] as int? ?? -1;
        return createRoute(
          BlocProvider(
            create: (context) => StudentDataCubit(),
            child: StudentDataView(programId: programId),
          ),
          settings,
        );
      case RoutePaths.workingSchedule:
        return createRoute(const WorkingSchedule(), settings);
      case RoutePaths.examViewPath:
        var arguemtns = settings.arguments as Map<String, dynamic>;
        // var cubit = arguments['cubit'] as TestsAndDeliveryCubit;
        int quizId = arguemtns['quizId'] as int;
        return createRoute(
          BlocProvider.value(
            value: sl<TestsAndDeliveryCubit>(),
            child: ExamView(quizId: quizId),
          ),
          settings,
        );
      case RoutePaths.editWorkHours:
        return createRoute(const EditWorkHours(), settings);
      case RoutePaths.showUsersQuizAnswers:
        var arguemtns = settings.arguments as Map<String, dynamic>;
        int quizId = arguemtns["quizId"] as int? ?? -1;
        String quizTitle = arguemtns["quizTitle"] as String? ?? "null title";
        return createRoute(
          ShowUsersQuizAnswers(quizTitle: quizTitle, quizId: quizId),
          settings,
        );
      case RoutePaths.cancelationRequests:
        return createRoute(
          BlocProvider(
            create: (context) =>
                CancelationRequestsCubit(getCancelationRequestsUsecase: sl()),
            child: const CancelationRequests(),
          ),
          settings,
        );
      case RoutePaths.lectureView:
        int sessionId = settings.arguments as int? ?? -1;
        return createRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (BuildContext context) => StudentsCubit(
                  getUserReportsUseCase: sl(),
                  getMyStudentsUsecase: sl(),
                  getStudentAssignmentUsecase: sl(),
                  getUserFeedbackUsecase: sl(),
                  getUserQuizzesUsecase: sl(),
                  getUserSessionUsecase: sl(),
                  showUserProfileUsecase: sl(),
                  makeFeedbackReadUsecase: sl(),
                  getReportQuestionsUseCase: sl(),
                ),
              ),
              BlocProvider(
                create: (BuildContext context) => CancelationRequestsCubit(
                  getCancelationRequestsUsecase: sl(),
                ),
              ),
              BlocProvider(
                create: (BuildContext context) => ActivitiesCubit(
                  getActivityByIdUseCase: sl(),
                  getAllActivitiesUseCase: sl(),
                  getAllActivityFoldersUseCase: sl(),
                  getAllWordWallUseCase: sl(),
                  getFolderByIdUseCase: sl(),
                  // getWordWallByIdUseCase: sl(),
                ),
              ),
            ],
            child: LectureView(sessionId: sessionId),
          ),
          settings,
        );
      case RoutePaths.lectureDetailsView:
        return createRoute(const LectureDetailsView(), settings);
      case RoutePaths.homeNotificationView:
        return createRoute(const HomeNotificationView(), settings);
      case RoutePaths.lectureReportView:
        var arguments = settings.arguments as Map<String, dynamic>;
        int programId = arguments['programId'] as int? ?? 0;
        List<int> userIds = arguments['userId'] as List<int>? ?? [];
        int sessionId = arguments['sessionId'] as int? ?? 0;
        return createRoute(
          BlocProvider(
            create: (context) => LectureReportCubit(
              postSessionAssignmentUsecase: sl(),
              getReportQuestionsUseCase: sl(),
              postSessionReportUsecase: sl(),
              getRateOptionsUseCase: sl(),
              rateMeetingSessionUseCase: sl(),
            ),
            child: LectureReportView(
              programId: programId,
              userId: userIds,
              sessionId: sessionId,
            ),
          ),
          settings,
        );
      case RoutePaths.homeworkEvaluationPath:
        var arguments = settings.arguments as Map<String, dynamic>;
        var cubit = arguments["cubit"] as TestsAndDeliveryCubit;
        var assignmentId = arguments["assignmentId"] as int? ?? -1;
        return createRoute(
          BlocProvider.value(
            value: cubit,
            child: HomeWorkEvaluationView(assignmentId: assignmentId),
          ),
          settings,
        );
      case RoutePaths.circularLoading:
        return createRoute(const CircularProgressIndicatorScreen(), settings);
      case RoutePaths.chooseStudentDelivery:
        return createRoute(const ChooseStudentDelivery(), settings);
      case RoutePaths.joinedLectureScreen:
        return createRoute(const JoinedLectureScreen(), settings);
      case RoutePaths.myVisaAccountPath:
        var cubit = settings.arguments as FinancialTransactionsCubit;
        return createRoute(
          BlocProvider.value(value: cubit, child: const MyVisaAccountsScreen()),
          settings,
        );
      case RoutePaths.addNewCardPath:
        var arguments = settings.arguments as Map<String, dynamic>;
        var cubit = arguments["cubit"] as FinancialTransactionsCubit;
        return createRoute(
          BlocProvider.value(value: cubit, child: const AddNewCardScreen()),
          settings,
        );
      case RoutePaths.transferBillScreen:
        return createRoute(const TransferBillScreen(), settings);
      case RoutePaths.studentPreferencesPath:
        return createRoute(
          BlocProvider(
            create: (context) => StudentPreferencesCubit(
              getInstructorMaxGenderAgeUseCase: sl(),
              updateInstructorMaxGenderAgeUseCase: sl(),
            ),
            child: StudentPreferencesView(),
          ),
          settings,
        );
      case RoutePaths.studentPreferencesEditPath:
        StudentPreferencesCubit cubit =
            settings.arguments as StudentPreferencesCubit;
        return createRoute(
          BlocProvider.value(value: cubit, child: StudentPreferencesEdit()),
          settings,
        );
      case RoutePaths.withdrawalRequestPath:
        var cubit = settings.arguments as FinancialTransactionsCubit;
        return createRoute(
          BlocProvider.value(
            value: cubit,
            child: const WithdrawalRequestScreen(),
          ),
          settings,
        );
      case RoutePaths.wordWallPath:
        String iFrame = settings.arguments as String;
        return createRoute(WordWallView(iframeUrl: iFrame), settings);
      case RoutePaths.activitySearchView:
        return createRoute(ActivitySearchView(), settings);
      case RoutePaths.flashCardPath:
        int flashCardId = settings.arguments as int;
        return createRoute(
          BlocProvider(
            create: (context) => FlashcardCubit(),
            child: FlashcardView(flashCardId: flashCardId),
          ),
          settings,
        );
      case RoutePaths.activitiesMediaPath:
        int mediaId = settings.arguments as int;
        return createRoute(
          BlocProvider(
            create: (context) => MediaCubit(),
            child: ActivitiesMediaView(activityId: mediaId),
          ),
          settings,
        );

      default:
        return createRoute(const Layout(programId: -1), settings);
    }
  }
}

Route createRoute(Widget widget, RouteSettings settings) {
  return PageRouteBuilder(
    settings: settings,
    pageBuilder: (context, animation, secondaryAnimation) => widget,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(0.0, 1.0);
      const end = Offset.zero;
      const curve = Curves.ease;
      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}
