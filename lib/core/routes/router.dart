import 'package:eazifly/core/component/loading_screen.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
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
import 'package:eazifly/presentation/view/splash_screen/splash_view.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/student_answer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/student_data_screen.dart';
import 'package:eazifly/presentation/view/students_view/students_view.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/edit_work_hours.dart';
import 'package:eazifly/presentation/view/working_schedule/working_schedule.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../presentation/view/settings/student_preferences/student_preferences.dart';

final navKey = GlobalKey<NavigatorState>();
final RouteObserver<PageRoute> navigatorObservers = RouteObserver<PageRoute>();

class AppRouter {
  static Route<dynamic>? onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case RoutePaths.layoutPath:
        return createRoute(const Layout());
      case RoutePaths.insertPhoneNumPath:
        return createRoute(InsertPhoneNumber());
      case RoutePaths.loginPath:
        return createRoute(
          BlocProvider(
            create: (context) => LoginCubit(sl()),
            child: const Login(),
          ),
        );
      case RoutePaths.settingsPath:
        return createRoute(SettingsView());
      case RoutePaths.addNewHosts:
        return createRoute(
          BlocProvider(
            create: (context) => HostsCubit(
              showAllHostsUseCase: sl(),
              showInstructorProfileUseCase: sl(),
              addInstructorNewHostUseCase: sl(),
            ),
            child: AddNewHost(),
          ),
        );
      case RoutePaths.viewAllStudents:
        var arguments = settings.arguments as Map<String, dynamic>;
        var cubit = arguments["cubit"] as ProgramDetailsCubit;
        int programId = arguments["programId"] as int;
        return createRoute(
          BlocProvider.value(
            value: cubit,
            child: ViewAllStudents(programId: programId),
          ),
        );
      case RoutePaths.editProfile:
        var cubit = settings.arguments as AccountdataCubit;
        return createRoute(
          BlocProvider.value(value: cubit, child: const EditProfile()),
        );
      case RoutePaths.lectureReportDetailsView:
        return createRoute(const LectureReportDetailsView());
      case RoutePaths.createNewDeliveryPath:
        return createRoute(
          BlocProvider(
            create: (context) => CreatenewdeliveryCubit(
              // postSessionAssignmentUsecase: sl(),
              updateSessionAssignmentUsecase: sl(),
            ),
            child: const CreateNewDelivery(),
          ),
        );
      case RoutePaths.accountDataPath:
        return createRoute(
          BlocProvider(
            create: (context) => AccountdataCubit(updateProfileUsecase: sl()),
            child: const AccountData(),
          ),
        );
      case RoutePaths.aboutAppPath:
        return createRoute(const AboutApp());
      case RoutePaths.changePassword:
        return createRoute(
          BlocProvider(
            create: (context) =>
                ChangePasswordCubit(changePasswordUsecase: sl()),
            child: const ChangePasswordView(),
          ),
        );
      case RoutePaths.appointmentsPath:
        return createRoute(
          BlocProvider(
            create: (context) => AppointmentsCubit(getMySessionsUsecase: sl()),
            child: const AppointmentView(),
          ),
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
        );
      case RoutePaths.programsViewPath:
        return createRoute(const ProgramsView());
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
              getUserReportsUsecase: sl(),
            ),
            child: const StudentsView(),
          ),
        );
      case RoutePaths.studentDataScreenPath:
        var arguemtns = settings.arguments as Map<String, dynamic>;
        var cubit = arguemtns["cubit"] as StudentsCubit;
        int programId = arguemtns["programId"] as int;
        int userId = arguemtns["userId"] as int;
        return createRoute(
          BlocProvider.value(
            value: cubit,
            child: StudentDataScreen(programId: programId, userId: userId),
          ),
        );
      case RoutePaths.notificationPath:
        return createRoute(
          BlocProvider(
            create: (context) => NotificationCubit(),
            child: const NotificationView(),
          ),
        );
      case RoutePaths.improvementPath:
        return createRoute(const ImprovementScreen());
      case RoutePaths.programDetails:
        int programId = settings.arguments as int;
        return createRoute(
          BlocProvider(
            create: (context) => ProgramDetailsCubit(
              getProgramDetailsUsecase: sl(),
              getProgramUsersUsecase: sl(),
              getSessionsUsingProgramIdUsecase: sl(),
              getProgramQuizzesUsingProgramIdUsecase: sl(),
            ),
            child: ProgramDetailsView(programId: programId),
          ),
        );
      case RoutePaths.chatsViewPath:
        return createRoute(const ChatsView());
      case RoutePaths.statisticsPath:
        return createRoute(
          BlocProvider(
            create: (context) => StatisticsCubit(),
            child: const StatisticsScreen(),
          ),
        );
      case RoutePaths.studenChosenAnswer:
        return createRoute(const StudentChosenAnswer());
      case RoutePaths.splashScreen:
        return createRoute(const SplashScreen());
      case RoutePaths.questionSpecificationsScreen:
        var cubit = settings.arguments as CreateTestFromBeginningCubit;
        return createRoute(
          BlocProvider.value(
            value: cubit,
            child: const QuestionSpecificationsScreen(),
          ),
        );
      // case RoutePaths.questionBankPath:
      //   return createRoute(
      //     const QuestionBank(),
      //   );
      case RoutePaths.createNewTestPath:
        return createRoute(
          BlocProvider(
            create: (context) => CreateNewTestCubit(
              assignUsersToQuizUsecase: sl(),
              getProgramUsersUsecase: sl(),
              postQuizUsecase: sl(),
              regenerateQuizUsecase: sl(),
            ),
            child: const CreateNewTest(),
          ),
        );
      case RoutePaths.createTestFromBegininng:
        return createRoute(
          BlocProvider(
            create: (context) => CreateTestFromBeginningCubit(
              postQuizWithNewQuestionUsecase: sl(),
              postQuestionUsecase: sl(),
              updateQuestionUsecase: sl(),
              assignUsersToQuizUsecase: sl(),
              getProgramUsersUsecase: sl(),
            ),
            child: const CreateTestFromBegininng(),
          ),
        );
      case RoutePaths.createTestFromQuestionsBank:
        var cubit = settings.arguments as CreateNewTestCubit;
        return createRoute(
          BlocProvider.value(
            value: cubit,
            child: const CreateTestFromQuestionsBank(),
          ),
        );

      case RoutePaths.dmViewPath:
        var arguemtns = settings.arguments as Map<String, dynamic>;
        return createRoute(DmView(chatId: arguemtns['chatId'] as String));
      case RoutePaths.studentDataViewPath:
        var arguemtns = settings.arguments as Map<String, dynamic>;
        int programId = arguemtns["programId"] as int? ?? -1;
        return createRoute(
          BlocProvider(
            create: (context) => StudentDataCubit(),
            child: StudentDataView(programId: programId),
          ),
        );
      case RoutePaths.workingSchedule:
        return createRoute(const WorkingSchedule());
      case RoutePaths.examViewPath:
        var arguemtns = settings.arguments as Map<String, dynamic>;
        // var cubit = arguemtns['cubit'] as TestsAndDeliveryCubit;
        int quizId = arguemtns['quizId'] as int;
        return createRoute(
          BlocProvider.value(
            value: sl<TestsAndDeliveryCubit>(),
            child: ExamView(quizId: quizId),
          ),
        );
      case RoutePaths.editWorkHours:
        return createRoute(const EditWorkHours());
      case RoutePaths.showUsersQuizAnswers:
        var arguemtns = settings.arguments as Map<String, dynamic>;
        int quizId = arguemtns["quizId"] as int? ?? -1;
        String quizTitle = arguemtns["quizTitle"] as String? ?? "null title";
        return createRoute(
          ShowUsersQuizAnswers(quizTitle: quizTitle, quizId: quizId),
        );
      case RoutePaths.cancelationRequests:
        return createRoute(
          BlocProvider(
            create: (context) =>
                CancelationRequestsCubit(getCancelationRequestsUsecase: sl()),
            child: const CancelationRequests(),
          ),
        );
      case RoutePaths.lectureView:
        int sessionId = settings.arguments as int;
        return createRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (BuildContext context) => StudentsCubit(
                  getUserReportsUsecase: sl(),
                  getMyStudentsUsecase: sl(),
                  getStudentAssignmentUsecase: sl(),
                  getUserFeedbackUsecase: sl(),
                  getUserQuizzesUsecase: sl(),
                  getUserSessionUsecase: sl(),
                  showUserProfileUsecase: sl(),
                  makeFeedbackReadUsecase: sl(),
                ),
              ),
            ],
            child: LectureView(sessionId: sessionId),
          ),
        );
      case RoutePaths.lectureDetailsView:
        return createRoute(const LectureDetailsView());
      case RoutePaths.homeNotificationView:
        return createRoute(const HomeNotificationView());
      case RoutePaths.lectureReportView:
        var arguemtns = settings.arguments as Map<String, dynamic>;
        int programId = arguemtns['programId'] as int? ?? 0;
        int userId = arguemtns['userId'] as int? ?? 0;
        int sessionId = arguemtns['sessionId'] as int? ?? 0;
        return createRoute(
          BlocProvider(
            create: (context) => LecturereportCubit(
              postSessionAssignmentUsecase: sl(),
              getReportQuestionsUsecase: sl(),
              postSessionReportUsecase: sl(),
            ),
            child: LectureReportView(
              programId: programId,
              userId: userId,
              sessionId: sessionId,
            ),
          ),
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
        );
      case RoutePaths.circularLoading:
        return createRoute(const CircularProgressIndicatorScreen());
      case RoutePaths.chooseStudentDelivery:
        return createRoute(const ChooseStudentDelivery());
      case RoutePaths.joinedLectureScreen:
        return createRoute(const JoinedLectureScreen());
      case RoutePaths.myVisaAccountPath:
        var cubit = settings.arguments as FinancialTransactionsCubit;
        return createRoute(
          BlocProvider.value(value: cubit, child: const MyVisaAccountsScreen()),
        );
      case RoutePaths.addNewCardPath:
        var arguments = settings.arguments as Map<String, dynamic>;
        var cubit = arguments["cubit"] as FinancialTransactionsCubit;
        return createRoute(
          BlocProvider.value(value: cubit, child: const AddNewCardScreen()),
        );
      case RoutePaths.transferBillScreen:
        return createRoute(const TransferBillScreen());
      case RoutePaths.studentPreferencesPath:
        return createRoute(
          BlocProvider(
            create: (context) => StudentPreferencesCubit(),
            child: StudentPreferences(),
          ),
        );
      case RoutePaths.withdrawalRequestPath:
        var cubit = settings.arguments as FinancialTransactionsCubit;
        return createRoute(
          BlocProvider.value(
            value: cubit,
            child: const WithdrawalRequestScreen(),
          ),
        );
      default:
        return createRoute(const Layout());
    }
  }
}

Route createRoute(Widget widget, {BuildContext? context}) {
  return PageRouteBuilder(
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
