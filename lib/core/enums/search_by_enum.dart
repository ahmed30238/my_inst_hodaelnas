import 'package:flutter/material.dart';

enum SearchByEnum {
  name('name', 'الاسم', Icons.person_outline),
  phone('phone', 'رقم الهاتف', Icons.phone_outlined);

  final String requestValue;
  final String title;
  final IconData icon;

  const SearchByEnum(this.requestValue, this.title, this.icon);
}

extension SearchByExtension on SearchByEnum {
  String get title => switch (this) {
    SearchByEnum.phone => 'رقم التليفون',
    SearchByEnum.name => "الاسم",
  };

  String get requestValue => switch (this) {
    SearchByEnum.phone => "phone",
    SearchByEnum.name => "name",
  };
}
