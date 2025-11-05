import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'lang/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// Welcoming message displayed on the main screen or upon login
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get helloWorld;

  /// Placeholder text shown in search input field before user types
  ///
  /// In en, this message translates to:
  /// **'Write to search'**
  String get searchHint;

  /// Title for the lecture schedule page or section
  ///
  /// In en, this message translates to:
  /// **'Lecture Schedule'**
  String get lectureSchedule;

  /// Button or link text to view all items in a list
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// Loading message displayed while fetching additional content
  ///
  /// In en, this message translates to:
  /// **'Loading more...'**
  String get loadingMore;

  /// Button text to load more items from a list
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// Button text shown on error screens to retry the action
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// Title for the section displaying weekly working hours
  ///
  /// In en, this message translates to:
  /// **'Weekly Working Hours'**
  String get weeklyWorkingHours;

  /// Title for the app settings page
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Message displayed when no appointments have been modified
  ///
  /// In en, this message translates to:
  /// **'No changes were made'**
  String get noChangesMade;

  /// Label for language selection option in settings
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Arabic language option
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// English language option
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Error message shown when appointment times overlap
  ///
  /// In en, this message translates to:
  /// **'There is an overlap between these times and other times'**
  String get timeOverlap;

  /// Validation error message for end time must be after start time
  ///
  /// In en, this message translates to:
  /// **'The end time must be after the start time'**
  String get endTimeAfterStart;

  /// Message displayed when there are no scheduled appointments
  ///
  /// In en, this message translates to:
  /// **'No available dates'**
  String get noDates;

  /// Title for edit work hours page or button
  ///
  /// In en, this message translates to:
  /// **'Edit Working Hours'**
  String get editWorkHours;

  /// Instructional text for selecting suitable working hours
  ///
  /// In en, this message translates to:
  /// **'Choose suitable working hours'**
  String get chooseSuitableHours;

  /// Error message when trying to save overlapping appointments
  ///
  /// In en, this message translates to:
  /// **'Cannot edit appointments due to overlap'**
  String get overlapError;

  /// Success message displayed after saving data
  ///
  /// In en, this message translates to:
  /// **'Saved successfully'**
  String get savedSuccessfully;

  /// Title for students section or page
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get students;

  /// Message displayed when there are no assignment submissions
  ///
  /// In en, this message translates to:
  /// **'No deliveries'**
  String get noDeliveries;

  /// Message displayed when there are no exams available
  ///
  /// In en, this message translates to:
  /// **'No exams'**
  String get noExams;

  /// Message displayed when there are no notes available
  ///
  /// In en, this message translates to:
  /// **'No notes'**
  String get noNotes;

  /// Label or icon text for favorite/starred items
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// Text showing elapsed time (minutes ago)
  ///
  /// In en, this message translates to:
  /// **'minutes ago'**
  String get minutesAgo;

  /// Button text to re-enter a lecture or session
  ///
  /// In en, this message translates to:
  /// **'Re-enter'**
  String get reEnter;

  /// Time unit label for days (plural)
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// Time unit label for hours (plural)
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hours;

  /// Label for lecture name input field or display
  ///
  /// In en, this message translates to:
  /// **'Lecture name'**
  String get lectureName;

  /// Label showing the name of the next lecture
  ///
  /// In en, this message translates to:
  /// **'Next lecture name'**
  String get nextLectureName;

  /// Label for student name field
  ///
  /// In en, this message translates to:
  /// **'Student name'**
  String get studentName;

  /// Label for age field
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// Label for subscription renewal date
  ///
  /// In en, this message translates to:
  /// **'Renewal date'**
  String get renewalDate;

  /// Label for student attendance percentage
  ///
  /// In en, this message translates to:
  /// **'Attendance percentage'**
  String get attendancePercentage;

  /// Default text for items without a title
  ///
  /// In en, this message translates to:
  /// **'Without title'**
  String get withoutTitle;

  /// Default text for items without a description
  ///
  /// In en, this message translates to:
  /// **'Without description'**
  String get withoutDescription;

  /// Status label for read notifications or messages
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get read;

  /// Title for student report section
  ///
  /// In en, this message translates to:
  /// **'Report for student'**
  String get reportForStudent;

  /// Label indicating content is from the teacher
  ///
  /// In en, this message translates to:
  /// **'From teacher'**
  String get fromTeacher;

  /// Generic error message displayed when an error occurs
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// Label for program or course name
  ///
  /// In en, this message translates to:
  /// **'Program'**
  String get program;

  /// Label for the next scheduled appointment
  ///
  /// In en, this message translates to:
  /// **'Next appointment'**
  String get nextAppointment;

  /// Message displayed when teacher has no registered students
  ///
  /// In en, this message translates to:
  /// **'You have no registered students'**
  String get noRegisteredStudents;

  /// Error message when data fails to load
  ///
  /// In en, this message translates to:
  /// **'Error loading data'**
  String get dataLoadError;

  /// Button text to retry a failed action
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Time unit label for year
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// Search button or title text
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Label for email address field
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Title for account information page
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInformation;

  /// Title for schedule or appointments section
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// Button text to add links
  ///
  /// In en, this message translates to:
  /// **'Add Links'**
  String get addLinks;

  /// Title for lecture cancellation requests section
  ///
  /// In en, this message translates to:
  /// **'Lecture Cancellation Requests'**
  String get lectureCancellationRequests;

  /// Title for financial transactions page
  ///
  /// In en, this message translates to:
  /// **'Financial Transactions'**
  String get financialTransactions;

  /// Title for about app page
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get aboutApp;

  /// Button or page title for changing password
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// Label for question field in exam or FAQ
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get question;

  /// Label for answer field in exam or FAQ
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get answer;

  /// Title for programs or courses page
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get programs;

  /// Title for exams section or page
  ///
  /// In en, this message translates to:
  /// **'Exams'**
  String get exams;

  /// Title for statistics page
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// Back button text
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Message displayed when there are currently no students
  ///
  /// In en, this message translates to:
  /// **'No students currently'**
  String get noStudentsCurrently;

  /// Label for the next scheduled lecture
  ///
  /// In en, this message translates to:
  /// **'Next lecture'**
  String get nextLecture;

  /// Title for notifications page
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Label for data section or field
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get data;

  /// Label for messaging type selection
  ///
  /// In en, this message translates to:
  /// **'Messaging Type'**
  String get messagingType;

  /// Instructional text for choosing appropriate method
  ///
  /// In en, this message translates to:
  /// **'Choose suitable method'**
  String get chooseSuitableMethod;

  /// Label for the current ongoing lecture
  ///
  /// In en, this message translates to:
  /// **'Current Lecture'**
  String get currentLecture;

  /// Label for lecture scheduled time
  ///
  /// In en, this message translates to:
  /// **'Lecture Time'**
  String get lectureTime;

  /// Label for lecture duration
  ///
  /// In en, this message translates to:
  /// **'Lecture Duration'**
  String get lectureDuration;

  /// Example lecture name: Math lecture for grade six
  ///
  /// In en, this message translates to:
  /// **'Math Lecture for Grade Six'**
  String get mathLectureGradeSix;

  /// Title for student data section
  ///
  /// In en, this message translates to:
  /// **'Student Data'**
  String get studentData;

  /// Label for program name field
  ///
  /// In en, this message translates to:
  /// **'Program Name'**
  String get programName;

  /// Example student name
  ///
  /// In en, this message translates to:
  /// **'Ahmad Aymen'**
  String get ahmadAymen;

  /// Example homework title: Math homework for sixth grade primary
  ///
  /// In en, this message translates to:
  /// **'Math Homework for Sixth Grade Primary'**
  String get mathHomeworkGradeSixPrimary;

  /// Example report title
  ///
  /// In en, this message translates to:
  /// **'Report 1'**
  String get report1;

  /// Example report text placeholder
  ///
  /// In en, this message translates to:
  /// **'Example: This text is part of the process of improving the user experience through text. Example: This text is part of the process of improving the user experience through text.'**
  String get reportExample;

  /// Label for user name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get userName;

  /// Label indicating live status (ongoing lecture)
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get live;

  /// Button text to end the lecture
  ///
  /// In en, this message translates to:
  /// **'End Lecture'**
  String get endLecture;

  /// Confirmation dialog message asking if user wants to end the lecture
  ///
  /// In en, this message translates to:
  /// **'Do you want to end the lecture?'**
  String get doYouWantToEndLecture;

  /// Title for lecture data section
  ///
  /// In en, this message translates to:
  /// **'Lecture Data'**
  String get lectureData;

  /// Label indicating lecture is via Zoom app
  ///
  /// In en, this message translates to:
  /// **'Via Zoom App'**
  String get viaZoomApp;

  /// Button text to re-enter the lecture
  ///
  /// In en, this message translates to:
  /// **'Re-enter Lecture'**
  String get reEnterLecture;

  /// Button text to end lecture
  ///
  /// In en, this message translates to:
  /// **'End Lecture'**
  String get endLectureButton;

  /// Title for teacher's report about the lecture
  ///
  /// In en, this message translates to:
  /// **'Teacher\'s lecture report'**
  String get teacherLectureReport;

  /// Button text to create a new assignment
  ///
  /// In en, this message translates to:
  /// **'Create Assignment'**
  String get createAssignment;

  /// Title for student evaluation section
  ///
  /// In en, this message translates to:
  /// **'Student Evaluation'**
  String get studentEvaluation;

  /// Label for subscribed/enrolled students
  ///
  /// In en, this message translates to:
  /// **'Subscribed Students'**
  String get subscriptedStudents;

  /// Time unit label for minutes (plural)
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutes;

  /// Text showing elapsed time (3 minutes ago)
  ///
  /// In en, this message translates to:
  /// **'Since 3 minutes'**
  String get since3Minutes;

  /// Title for lecture report
  ///
  /// In en, this message translates to:
  /// **'Lecture Report'**
  String get lectureReport;

  /// Status label for items under review for cancellation
  ///
  /// In en, this message translates to:
  /// **'Under review for cancellation'**
  String get underReviewForCancellation;

  /// Message indicating the session has ended
  ///
  /// In en, this message translates to:
  /// **'Session finished'**
  String get sessionFinished;

  /// Message indicating the session is currently in progress
  ///
  /// In en, this message translates to:
  /// **'Session in progress'**
  String get sessionInProgress;

  /// Preposition used in time expressions (after)
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get after;

  /// Time unit label for single day
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// Time unit label for two days
  ///
  /// In en, this message translates to:
  /// **'Two days'**
  String get twoDay;

  /// Time unit label for single hour
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get hour;

  /// Time unit label for single minute
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get minute;

  /// Label indicating current time (now)
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get now;

  /// Button text to cancel a lecture
  ///
  /// In en, this message translates to:
  /// **'Cancel Lecture'**
  String get cancelLecture;

  /// Button text to navigate to/join the lecture
  ///
  /// In en, this message translates to:
  /// **'Go to Lecture'**
  String get goToLecture;

  /// Message indicating the lecture time hasn't arrived yet
  ///
  /// In en, this message translates to:
  /// **'Lecture time has not yet arrived'**
  String get lectureTimeNotYet;

  /// Button or title text for writing a report
  ///
  /// In en, this message translates to:
  /// **'Write Report'**
  String get writeReport;

  /// Question asking for the reason of cancellation
  ///
  /// In en, this message translates to:
  /// **'What is the reason for cancellation?'**
  String get whatCancelReason;

  /// Button text to submit a request
  ///
  /// In en, this message translates to:
  /// **'Submit Request'**
  String get submitRequest;

  /// Label for link/URL field
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get link;

  /// Message indicating the lecture hasn't started yet
  ///
  /// In en, this message translates to:
  /// **'Lecture has not started yet'**
  String get lectureNotStarted;

  /// Label for assignment title field
  ///
  /// In en, this message translates to:
  /// **'Assignment Title'**
  String get assignmentTitle;

  /// Label prefix for examples
  ///
  /// In en, this message translates to:
  /// **'Example:'**
  String get example;

  /// Label for assignment text/content field
  ///
  /// In en, this message translates to:
  /// **'Assignment Text'**
  String get assignmentText;

  /// Label for assignment submission deadline
  ///
  /// In en, this message translates to:
  /// **'Assignment Deadline'**
  String get assignmentDeadline;

  /// Button text to go to next step or page
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Label for first choice/option in multiple choice
  ///
  /// In en, this message translates to:
  /// **'Choice 1'**
  String get choice1;

  /// Conjunction word (and)
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// Label for improvement section or feature
  ///
  /// In en, this message translates to:
  /// **'Improvement'**
  String get improvement;

  /// Title for exams and assignments section
  ///
  /// In en, this message translates to:
  /// **'Exams & Assignments'**
  String get examsAssignments;

  /// Title for community section
  ///
  /// In en, this message translates to:
  /// **'Our Community'**
  String get community;

  /// Title for managements/departments section
  ///
  /// In en, this message translates to:
  /// **'Managements'**
  String get managements;

  /// Title for control panel/dashboard
  ///
  /// In en, this message translates to:
  /// **'Control Panel'**
  String get controlPanel;

  /// Title for personal data section
  ///
  /// In en, this message translates to:
  /// **'Personal Data'**
  String get personalData;

  /// Label for main/home page
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get main;

  /// Button text to create a new test/exam
  ///
  /// In en, this message translates to:
  /// **'Create New Test'**
  String get createNewTest;

  /// Button text to create a new assignment
  ///
  /// In en, this message translates to:
  /// **'Create New Assignment'**
  String get createNewDelivery;

  /// Label for assignment submission text field
  ///
  /// In en, this message translates to:
  /// **'Assignment Text'**
  String get deliveryText;

  /// Label for student's answer section
  ///
  /// In en, this message translates to:
  /// **'Student Answer'**
  String get studentAnswer;

  /// Label for student's file attachments
  ///
  /// In en, this message translates to:
  /// **'Student Attachments'**
  String get studentAttachments;

  /// Title for answer evaluation section
  ///
  /// In en, this message translates to:
  /// **'Answer Evaluation'**
  String get answerEvaluation;

  /// Message displayed when there are no file attachments
  ///
  /// In en, this message translates to:
  /// **'No attachments'**
  String get noAttachments;

  /// Label for PDF file type
  ///
  /// In en, this message translates to:
  /// **'PDF File'**
  String get pdfFile;

  /// Generic label for file
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get file;

  /// Status label indicating item has been reviewed
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get reviewed;

  /// Status label indicating something is new
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newWord;

  /// Status label indicating something has been updated
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updated;

  /// Error message when assignments fail to load
  ///
  /// In en, this message translates to:
  /// **'An error occurred while loading assignments'**
  String get assignmentError;

  /// Label for renewal percentage
  ///
  /// In en, this message translates to:
  /// **'Renewal percent'**
  String get renewalPercent;

  /// Label for students count
  ///
  /// In en, this message translates to:
  /// **'Student count'**
  String get studentsCount;

  /// Label for student level/grade
  ///
  /// In en, this message translates to:
  /// **'Student level'**
  String get studentLevel;

  /// Error message when submissions fail to load
  ///
  /// In en, this message translates to:
  /// **'An error occurred while loading submissions'**
  String get errorLoadingSubmissions;

  /// Message displayed when there are no answers to show
  ///
  /// In en, this message translates to:
  /// **'No answers to display'**
  String get noAnswersToDisplay;

  /// Message displayed when there are no assignments
  ///
  /// In en, this message translates to:
  /// **'No assignments available'**
  String get noAssignments;

  /// Loading indicator message
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// Message displayed when no students have submitted yet
  ///
  /// In en, this message translates to:
  /// **'No student has submitted yet'**
  String get noStudentSubmissions;

  /// Title for Q&A section
  ///
  /// In en, this message translates to:
  /// **'Questions and Answers'**
  String get questionsAndAnswers;

  /// Label for correct answer
  ///
  /// In en, this message translates to:
  /// **'Right Answer'**
  String get rightAnswer;

  /// Label for wrong answer
  ///
  /// In en, this message translates to:
  /// **'Wrong Answer'**
  String get wrongAnswer;

  /// Label for grade/mark
  ///
  /// In en, this message translates to:
  /// **'Mark'**
  String get mark;

  /// Message displayed when no students are available for this exam
  ///
  /// In en, this message translates to:
  /// **'No students available for this quiz'**
  String get noStudentsAvailable;

  /// Message indicating student hasn't taken the exam yet
  ///
  /// In en, this message translates to:
  /// **'The student has not taken the exam yet'**
  String get studentDidNotTakeExam;

  /// Label for exam title/name
  ///
  /// In en, this message translates to:
  /// **'Exam title'**
  String get examTitle;

  /// Title for assignments section
  ///
  /// In en, this message translates to:
  /// **'Assignments'**
  String get assignments;

  /// Label for registered students
  ///
  /// In en, this message translates to:
  /// **'Registered student'**
  String get registeredStudent;

  /// Label for students who have completed
  ///
  /// In en, this message translates to:
  /// **'Completed student'**
  String get completedStudent;

  /// Button text to show/display content
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// Message displayed when there are no chat conversations
  ///
  /// In en, this message translates to:
  /// **'No chats available'**
  String get noChatsAvailable;

  /// Message displayed when there are no notifications
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// Message displayed when no notifications have been found yet
  ///
  /// In en, this message translates to:
  /// **'No notifications found yet'**
  String get noNotificationsFound;

  /// Button text to refresh content
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// Generic unknown error message
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// Button text to show today's content
  ///
  /// In en, this message translates to:
  /// **'Show Today'**
  String get showToday;

  /// Message displayed when there is no data available
  ///
  /// In en, this message translates to:
  /// **'No Data Available'**
  String get noData;

  /// Title for account information section
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInfo;

  /// Button text to edit content
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Label for username in Arabic
  ///
  /// In en, this message translates to:
  /// **'Username in Arabic'**
  String get usernameAr;

  /// Hint/placeholder text for Arabic username field
  ///
  /// In en, this message translates to:
  /// **'Mohamed Essam El-Meligy'**
  String get usernameArHint;

  /// Label for username in English
  ///
  /// In en, this message translates to:
  /// **'Username in English'**
  String get usernameEn;

  /// Button text to logout
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Confirmation dialog message asking if user wants to logout
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirmation;

  /// Affirmative response (Yes)
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// Negative response (No)
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// Message displayed when there are no messages with clients
  ///
  /// In en, this message translates to:
  /// **'No messages with clients'**
  String get noMessagesWithClients;

  /// Instructional text encouraging user to start conversations with clients
  ///
  /// In en, this message translates to:
  /// **'Start a conversation with clients to follow up on their inquiries'**
  String get startConversationWithClients;

  /// Title for student preferences section
  ///
  /// In en, this message translates to:
  /// **'Student Preferences'**
  String get studentPreferences;

  /// Label for name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Label for phone number field
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// Displayed when the lecture has not started yet.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// Displayed when the lecture is currently in progress.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get started;

  /// Displayed when the lecture has ended but not yet finalized.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get ended;

  /// Displayed when the lecture is completely finished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// Displayed when the user missed attending the lecture.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get missed;

  /// Displayed when the lecture has been canceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get canceled;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
