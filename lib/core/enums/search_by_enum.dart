import 'package:eazifly/core/extensions/context.dart';
import 'package:flutter/material.dart';

enum SearchByEnum {
  name('name', Icons.person_outline),
  phone('phone', Icons.phone_outlined);

  final String requestValue;
  final IconData icon;

  const SearchByEnum(this.requestValue, this.icon);

  String localizedTitle(BuildContext context) {
    var lang = context.loc!;
    switch (this) {
      case SearchByEnum.name:
        return lang.name;
      case SearchByEnum.phone:
        return lang.phone;
    }
  }
}
