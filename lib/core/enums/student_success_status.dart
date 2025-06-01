enum StudentStatus {
  successful,
  acceptable,
  failed,
  newStudent;

  static StudentStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'successful':
      case 'ناجح':
        return StudentStatus.successful;
      case 'acceptable':
      case 'مقبول':
        return StudentStatus.acceptable;
      case 'failed':
      case 'راسب':
        return StudentStatus.failed;
      default:
        return StudentStatus.newStudent;
    }
  }
}

// في ملف extensions/string_extensions.dart أو أي ملف extensions عندك
extension StudentStatusExtension on String {
  StudentStatus toStudentStatus() {
    switch (toLowerCase()) {
      case 'successful':
      case 'ناجح':
        return StudentStatus.successful;
      case 'acceptable':
      case 'مقبول':
        return StudentStatus.acceptable;
      case 'failed':
      case 'راسب':
        return StudentStatus.failed;
      default:
        return StudentStatus.newStudent;
    }
  }
}
// String statusFromBackend = "successful";
// StudentStatus status = StudentStatus.fromString(statusFromBackend);
// BtnColors colors = studentStatus(status);