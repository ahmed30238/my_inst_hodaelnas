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

  /// No description provided for @helloWorld.
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get helloWorld;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Write to search'**
  String get searchHint;

  /// No description provided for @lectureSchedule.
  ///
  /// In en, this message translates to:
  /// **'Lecture Schedule'**
  String get lectureSchedule;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @loadingMore.
  ///
  /// In en, this message translates to:
  /// **'Loading more...'**
  String get loadingMore;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @weeklyWorkingHours.
  ///
  /// In en, this message translates to:
  /// **'Weekly Working Hours'**
  String get weeklyWorkingHours;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @noChangesMade.
  ///
  /// In en, this message translates to:
  /// **'No changes were made'**
  String get noChangesMade;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @timeOverlap.
  ///
  /// In en, this message translates to:
  /// **'There is an overlap between these times and other times'**
  String get timeOverlap;

  /// No description provided for @endTimeAfterStart.
  ///
  /// In en, this message translates to:
  /// **'The end time must be after the start time'**
  String get endTimeAfterStart;

  /// No description provided for @noDates.
  ///
  /// In en, this message translates to:
  /// **'No available dates'**
  String get noDates;

  /// No description provided for @editWorkHours.
  ///
  /// In en, this message translates to:
  /// **'Edit Working Hours'**
  String get editWorkHours;

  /// No description provided for @chooseSuitableHours.
  ///
  /// In en, this message translates to:
  /// **'Choose suitable working hours'**
  String get chooseSuitableHours;

  /// No description provided for @overlapError.
  ///
  /// In en, this message translates to:
  /// **'Cannot edit appointments due to overlap'**
  String get overlapError;

  /// No description provided for @savedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Saved successfully'**
  String get savedSuccessfully;

  /// No description provided for @students.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get students;

  /// No description provided for @noDeliveries.
  ///
  /// In en, this message translates to:
  /// **'No deliveries'**
  String get noDeliveries;

  /// No description provided for @noExams.
  ///
  /// In en, this message translates to:
  /// **'No exams'**
  String get noExams;

  /// No description provided for @noNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes'**
  String get noNotes;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'minutes ago'**
  String get minutesAgo;

  /// No description provided for @reEnter.
  ///
  /// In en, this message translates to:
  /// **'Re-enter'**
  String get reEnter;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hours;

  /// No description provided for @lectureName.
  ///
  /// In en, this message translates to:
  /// **'Lecture name'**
  String get lectureName;

  /// No description provided for @nextLectureName.
  ///
  /// In en, this message translates to:
  /// **'Next lecture name'**
  String get nextLectureName;

  /// No description provided for @studentName.
  ///
  /// In en, this message translates to:
  /// **'Student name'**
  String get studentName;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @renewalDate.
  ///
  /// In en, this message translates to:
  /// **'Renewal date'**
  String get renewalDate;

  /// No description provided for @attendancePercentage.
  ///
  /// In en, this message translates to:
  /// **'Attendance percentage'**
  String get attendancePercentage;

  /// No description provided for @withoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Without title'**
  String get withoutTitle;

  /// No description provided for @withoutDescription.
  ///
  /// In en, this message translates to:
  /// **'Without description'**
  String get withoutDescription;

  /// No description provided for @read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get read;

  /// No description provided for @reportForStudent.
  ///
  /// In en, this message translates to:
  /// **'Report for student'**
  String get reportForStudent;

  /// No description provided for @fromTeacher.
  ///
  /// In en, this message translates to:
  /// **'From teacher'**
  String get fromTeacher;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// No description provided for @program.
  ///
  /// In en, this message translates to:
  /// **'Program'**
  String get program;

  /// No description provided for @nextAppointment.
  ///
  /// In en, this message translates to:
  /// **'Next appointment'**
  String get nextAppointment;

  /// No description provided for @noRegisteredStudents.
  ///
  /// In en, this message translates to:
  /// **'You have no registered students'**
  String get noRegisteredStudents;

  /// No description provided for @dataLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading data'**
  String get dataLoadError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @accountInformation.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInformation;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @addLinks.
  ///
  /// In en, this message translates to:
  /// **'Add Links'**
  String get addLinks;

  /// No description provided for @lectureCancellationRequests.
  ///
  /// In en, this message translates to:
  /// **'Lecture Cancellation Requests'**
  String get lectureCancellationRequests;

  /// No description provided for @financialTransactions.
  ///
  /// In en, this message translates to:
  /// **'Financial Transactions'**
  String get financialTransactions;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get aboutApp;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @question.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get question;

  /// No description provided for @answer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get answer;

  /// No description provided for @programs.
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get programs;

  /// No description provided for @exams.
  ///
  /// In en, this message translates to:
  /// **'Exams'**
  String get exams;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @noStudentsCurrently.
  ///
  /// In en, this message translates to:
  /// **'No students currently'**
  String get noStudentsCurrently;

  /// No description provided for @nextLecture.
  ///
  /// In en, this message translates to:
  /// **'Next lecture'**
  String get nextLecture;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @data.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get data;

  /// No description provided for @messagingType.
  ///
  /// In en, this message translates to:
  /// **'Messaging Type'**
  String get messagingType;

  /// No description provided for @chooseSuitableMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose suitable method'**
  String get chooseSuitableMethod;

  /// No description provided for @currentLecture.
  ///
  /// In en, this message translates to:
  /// **'Current Lecture'**
  String get currentLecture;

  /// No description provided for @lectureTime.
  ///
  /// In en, this message translates to:
  /// **'Lecture Time'**
  String get lectureTime;

  /// No description provided for @lectureDuration.
  ///
  /// In en, this message translates to:
  /// **'Lecture Duration'**
  String get lectureDuration;

  /// No description provided for @mathLectureGradeSix.
  ///
  /// In en, this message translates to:
  /// **'Math Lecture for Grade Six'**
  String get mathLectureGradeSix;

  /// No description provided for @studentData.
  ///
  /// In en, this message translates to:
  /// **'Student Data'**
  String get studentData;

  /// No description provided for @programName.
  ///
  /// In en, this message translates to:
  /// **'Program Name'**
  String get programName;

  /// No description provided for @ahmadAymen.
  ///
  /// In en, this message translates to:
  /// **'Ahmad Aymen'**
  String get ahmadAymen;

  /// No description provided for @mathHomeworkGradeSixPrimary.
  ///
  /// In en, this message translates to:
  /// **'Math Homework for Sixth Grade Primary'**
  String get mathHomeworkGradeSixPrimary;

  /// No description provided for @report1.
  ///
  /// In en, this message translates to:
  /// **'Report 1'**
  String get report1;

  /// No description provided for @reportExample.
  ///
  /// In en, this message translates to:
  /// **'Example: This text is part of the process of improving the user experience through text. Example: This text is part of the process of improving the user experience through text.'**
  String get reportExample;

  /// No description provided for @userName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get userName;

  /// No description provided for @live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get live;

  /// No description provided for @endLecture.
  ///
  /// In en, this message translates to:
  /// **'End Lecture'**
  String get endLecture;

  /// No description provided for @doYouWantToEndLecture.
  ///
  /// In en, this message translates to:
  /// **'Do you want to end the lecture?'**
  String get doYouWantToEndLecture;

  /// No description provided for @lectureData.
  ///
  /// In en, this message translates to:
  /// **'Lecture Data'**
  String get lectureData;

  /// No description provided for @viaZoomApp.
  ///
  /// In en, this message translates to:
  /// **'Via Zoom App'**
  String get viaZoomApp;

  /// No description provided for @reEnterLecture.
  ///
  /// In en, this message translates to:
  /// **'Re-enter Lecture'**
  String get reEnterLecture;

  /// No description provided for @endLectureButton.
  ///
  /// In en, this message translates to:
  /// **'End Lecture'**
  String get endLectureButton;

  /// No description provided for @teacherLectureReport.
  ///
  /// In en, this message translates to:
  /// **'Teacher\'s lecture report'**
  String get teacherLectureReport;

  /// No description provided for @createAssignment.
  ///
  /// In en, this message translates to:
  /// **'Create Assignment'**
  String get createAssignment;

  /// No description provided for @studentEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Student Evaluation'**
  String get studentEvaluation;

  /// No description provided for @subscriptedStudents.
  ///
  /// In en, this message translates to:
  /// **'Subscribed Students'**
  String get subscriptedStudents;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutes;

  /// No description provided for @since3Minutes.
  ///
  /// In en, this message translates to:
  /// **'Since 3 minutes'**
  String get since3Minutes;

  /// No description provided for @lectureReport.
  ///
  /// In en, this message translates to:
  /// **'Lecture Report'**
  String get lectureReport;

  /// No description provided for @finished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// No description provided for @underReviewForCancellation.
  ///
  /// In en, this message translates to:
  /// **'Under review for cancellation'**
  String get underReviewForCancellation;

  /// No description provided for @sessionFinished.
  ///
  /// In en, this message translates to:
  /// **'Session finished'**
  String get sessionFinished;

  /// No description provided for @sessionInProgress.
  ///
  /// In en, this message translates to:
  /// **'Session in progress'**
  String get sessionInProgress;

  /// No description provided for @after.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get after;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @twoDay.
  ///
  /// In en, this message translates to:
  /// **'Two days'**
  String get twoDay;

  /// No description provided for @hour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get hour;

  /// No description provided for @minute.
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get minute;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get now;

  /// No description provided for @cancelLecture.
  ///
  /// In en, this message translates to:
  /// **'Cancel Lecture'**
  String get cancelLecture;

  /// No description provided for @goToLecture.
  ///
  /// In en, this message translates to:
  /// **'Go to Lecture'**
  String get goToLecture;

  /// No description provided for @lectureTimeNotYet.
  ///
  /// In en, this message translates to:
  /// **'Lecture time has not yet arrived'**
  String get lectureTimeNotYet;

  /// No description provided for @writeReport.
  ///
  /// In en, this message translates to:
  /// **'Write Report'**
  String get writeReport;

  /// No description provided for @whatCancelReason.
  ///
  /// In en, this message translates to:
  /// **'What is the reason for cancellation?'**
  String get whatCancelReason;

  /// No description provided for @submitRequest.
  ///
  /// In en, this message translates to:
  /// **'Submit Request'**
  String get submitRequest;

  /// No description provided for @link.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get link;

  /// No description provided for @lectureNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Lecture has not started yet'**
  String get lectureNotStarted;

  /// No description provided for @assignmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Assignment Title'**
  String get assignmentTitle;

  /// No description provided for @example.
  ///
  /// In en, this message translates to:
  /// **'Example:'**
  String get example;

  /// No description provided for @assignmentText.
  ///
  /// In en, this message translates to:
  /// **'Assignment Text'**
  String get assignmentText;

  /// No description provided for @assignmentDeadline.
  ///
  /// In en, this message translates to:
  /// **'Assignment Deadline'**
  String get assignmentDeadline;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @choice1.
  ///
  /// In en, this message translates to:
  /// **'Choice 1'**
  String get choice1;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @improvement.
  ///
  /// In en, this message translates to:
  /// **'Improvement'**
  String get improvement;

  /// No description provided for @examsAssignments.
  ///
  /// In en, this message translates to:
  /// **'Exams & Assignments'**
  String get examsAssignments;

  /// No description provided for @community.
  ///
  /// In en, this message translates to:
  /// **'Our Community'**
  String get community;

  /// No description provided for @managements.
  ///
  /// In en, this message translates to:
  /// **'Managements'**
  String get managements;

  /// No description provided for @controlPanel.
  ///
  /// In en, this message translates to:
  /// **'Control Panel'**
  String get controlPanel;

  /// No description provided for @personalData.
  ///
  /// In en, this message translates to:
  /// **'Personal Data'**
  String get personalData;

  /// No description provided for @main.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get main;

  /// No description provided for @createNewTest.
  ///
  /// In en, this message translates to:
  /// **'Create New Test'**
  String get createNewTest;

  /// No description provided for @createNewDelivery.
  ///
  /// In en, this message translates to:
  /// **'Create New Assignment'**
  String get createNewDelivery;

  /// No description provided for @deliveryText.
  ///
  /// In en, this message translates to:
  /// **'Assignment Text'**
  String get deliveryText;

  /// No description provided for @studentAnswer.
  ///
  /// In en, this message translates to:
  /// **'Student Answer'**
  String get studentAnswer;

  /// No description provided for @studentAttachments.
  ///
  /// In en, this message translates to:
  /// **'Student Attachments'**
  String get studentAttachments;

  /// No description provided for @answerEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Answer Evaluation'**
  String get answerEvaluation;

  /// No description provided for @noAttachments.
  ///
  /// In en, this message translates to:
  /// **'No attachments'**
  String get noAttachments;

  /// No description provided for @pdfFile.
  ///
  /// In en, this message translates to:
  /// **'PDF File'**
  String get pdfFile;

  /// No description provided for @file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get file;

  /// No description provided for @reviewed.
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get reviewed;

  /// No description provided for @newWord.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newWord;

  /// No description provided for @updated.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updated;

  /// No description provided for @assignmentError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while loading assignments'**
  String get assignmentError;

  /// No description provided for @renewalPercent.
  ///
  /// In en, this message translates to:
  /// **'Renewal percent'**
  String get renewalPercent;

  /// No description provided for @studentsCount.
  ///
  /// In en, this message translates to:
  /// **'Student count'**
  String get studentsCount;

  /// No description provided for @studentLevel.
  ///
  /// In en, this message translates to:
  /// **'Student level'**
  String get studentLevel;

  /// No description provided for @errorLoadingSubmissions.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while loading submissions'**
  String get errorLoadingSubmissions;

  /// No description provided for @noAnswersToDisplay.
  ///
  /// In en, this message translates to:
  /// **'No answers to display'**
  String get noAnswersToDisplay;

  /// No description provided for @noAssignments.
  ///
  /// In en, this message translates to:
  /// **'No assignments available'**
  String get noAssignments;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @noStudentSubmissions.
  ///
  /// In en, this message translates to:
  /// **'No student has submitted yet'**
  String get noStudentSubmissions;

  /// No description provided for @questionsAndAnswers.
  ///
  /// In en, this message translates to:
  /// **'Questions and Answers'**
  String get questionsAndAnswers;

  /// No description provided for @rightAnswer.
  ///
  /// In en, this message translates to:
  /// **'Right Answer'**
  String get rightAnswer;

  /// No description provided for @wrongAnswer.
  ///
  /// In en, this message translates to:
  /// **'Wrong Answer'**
  String get wrongAnswer;

  /// No description provided for @mark.
  ///
  /// In en, this message translates to:
  /// **'Mark'**
  String get mark;

  /// No description provided for @noStudentsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No students available for this quiz'**
  String get noStudentsAvailable;

  /// No description provided for @studentDidNotTakeExam.
  ///
  /// In en, this message translates to:
  /// **'The student has not taken the exam yet'**
  String get studentDidNotTakeExam;

  /// No description provided for @examTitle.
  ///
  /// In en, this message translates to:
  /// **'Exam title'**
  String get examTitle;

  /// No description provided for @assignments.
  ///
  /// In en, this message translates to:
  /// **'Assignments'**
  String get assignments;

  /// No description provided for @registeredStudent.
  ///
  /// In en, this message translates to:
  /// **'Registered student'**
  String get registeredStudent;

  /// No description provided for @completedStudent.
  ///
  /// In en, this message translates to:
  /// **'Completed student'**
  String get completedStudent;

  /// No description provided for @show.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// No description provided for @noChatsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No chats available'**
  String get noChatsAvailable;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// No description provided for @noNotificationsFound.
  ///
  /// In en, this message translates to:
  /// **'No notifications found yet'**
  String get noNotificationsFound;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// No description provided for @showToday.
  ///
  /// In en, this message translates to:
  /// **'Show Today'**
  String get showToday;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No Data Available'**
  String get noData;

  /// No description provided for @accountInfo.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInfo;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @usernameAr.
  ///
  /// In en, this message translates to:
  /// **'Username in Arabic'**
  String get usernameAr;

  /// No description provided for @usernameArHint.
  ///
  /// In en, this message translates to:
  /// **'Mohamed Essam El-Meligy'**
  String get usernameArHint;

  /// No description provided for @usernameEn.
  ///
  /// In en, this message translates to:
  /// **'Username in English'**
  String get usernameEn;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirmation;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @noMessagesWithClients.
  ///
  /// In en, this message translates to:
  /// **'No messages with clients'**
  String get noMessagesWithClients;

  /// No description provided for @startConversationWithClients.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation with clients to follow up on their inquiries'**
  String get startConversationWithClients;

  /// No description provided for @studentPreferences.
  ///
  /// In en, this message translates to:
  /// **'Student Preferences'**
  String get studentPreferences;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;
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
