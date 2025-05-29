import 'package:dio/dio.dart';

class UpdateProfileTojson {
  final String age;
  final String whatsApp;
  final String address;
  final String email;
  final String phone;
  final String reason;
  final String nameEn;
  final String nameAr;
  final String? image; // للمسار
  final MultipartFile? imageFile; // للـ MultipartFile المباشر

  UpdateProfileTojson({
    required this.age,
    required this.whatsApp,
    required this.address,
    required this.email,
    required this.phone,
    required this.reason,
    required this.nameEn,
    required this.nameAr,
    this.image,
    this.imageFile,
  });
  Map<String, dynamic> toJson() {
    return {
      'age': age,
      'whats_app': whatsApp,
      'address': address,
      'email': email,
      'phone': phone,
      'reason': reason,
      'name_en': nameEn,
      'name_ar': nameAr,
      'image': image,
    };
  }
}
/*
age,
whats_app,
address,
email,
phone,
reason,
image,
image,
name_en,
name_ar
 */
