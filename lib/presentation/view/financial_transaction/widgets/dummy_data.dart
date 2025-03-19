
import 'package:eazifly/core/images/my_images.dart';

class FinancialOperationsModel {
  final String icon;
  final String text;

  FinancialOperationsModel({
    required this.icon,
    required this.text,
  });
}

var financialOperationsList = [
  FinancialOperationsModel(
    icon: MyImages.transactionRequest,
    text: "طلب سحب ",
  ),
  FinancialOperationsModel(
    icon: MyImages.withdrawMoney,
    text: "سحب",
  ),
  FinancialOperationsModel(
    icon: MyImages.moneyUncolored,
    text: "حساباتي",
  ),
];
