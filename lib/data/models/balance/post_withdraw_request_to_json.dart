class PostWithdrawRequestToJson {
  final String amount;
  final String note;
  final int instructorId;
  final int instructorPaymentMethodId;

  PostWithdrawRequestToJson({
    required this.amount,
    required this.note,
    required this.instructorId,
    required this.instructorPaymentMethodId,
  });

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "note": note,
        "instructor_id": instructorId,
        "instructor_payment_method_id": instructorPaymentMethodId,
      };
}
