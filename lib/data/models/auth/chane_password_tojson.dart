class ChangePasswordTojson {
  final String currentPassword;
  final String newPassword;
  final String confirmNewPassword;

  ChangePasswordTojson({
    required this.currentPassword,
    required this.newPassword,
    required this.confirmNewPassword,
  });
  Map<String, dynamic> toJson() => {
        "password_confirmation": confirmNewPassword,
        "password": newPassword,
        "current_password": currentPassword,
      };
}
