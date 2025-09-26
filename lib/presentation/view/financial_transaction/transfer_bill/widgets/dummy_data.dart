
class BillDetailsModel {
  final String text;
  final String price;
  final String discrimination;

  BillDetailsModel(
      {required this.text, required this.price, required this.discrimination});
}

var billDetailsModelList = [
  BillDetailsModel(
    text: "إجمالي الساعات",
    price: "20",
    discrimination: "ساعة",
  ),
  BillDetailsModel(
    text: "سعر ساعة البرنامج",
    price: "400",
    discrimination: "ج.م",
  ),
  BillDetailsModel(
    text: "سعر ساعة البرنامج",
    price: "400",
    discrimination: "ج.م",
  ),
  BillDetailsModel(
    text: "سعر ساعة البرنامج",
    price: "400",
    discrimination: "ج.م",
  ),
];