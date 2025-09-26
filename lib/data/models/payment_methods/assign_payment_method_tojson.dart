class AssignPaymentMethodAccountInformationTojson {
  final String name;
  final String password;
  final String cardNumber;
  final String key;

  AssignPaymentMethodAccountInformationTojson({
    required this.name,
    required this.password,
    required this.cardNumber,
    required this.key,
  });

  Map<String, dynamic> toJson() {
    return {key: name, "password": password, "card_number": cardNumber};
  }
}

class AssignPaymentMethodTojson {
  final int instructorPaymentMethodId;
  final AssignPaymentMethodAccountInformationTojson accountInformation;

  AssignPaymentMethodTojson({
    required this.instructorPaymentMethodId,
    required this.accountInformation,
  });

  Map<String, dynamic> toJson() {
    return {
      "instructor_payment_method_id": instructorPaymentMethodId,
      "account_information": accountInformation.toJson(),
    };
  }
}
