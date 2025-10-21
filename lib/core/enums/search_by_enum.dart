import 'package:flutter/material.dart';

enum SearchByEnum {
  name('name', 'الاسم', Icons.person_outline),
  phone('phone', 'رقم الهاتف', Icons.phone_outlined);

  final String requestValue;
  final String title;
  final IconData icon;

  const SearchByEnum(this.requestValue, this.title, this.icon);
}
