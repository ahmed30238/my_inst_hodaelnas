import '../enums/search_by_enum.dart';
import 'package:flutter/material.dart';

class SearchConfig {
  final List<SearchByEnum> availableTypes;
  final String title;
  final Color? primaryColor;
  final TextStyle? titleStyle;
  final TextStyle? optionStyle;

  const SearchConfig({
    required this.availableTypes,
    this.title = 'البحث بواسطة',
    this.primaryColor,
    this.titleStyle,
    this.optionStyle,
  });

  static const SearchConfig defaultConfig = SearchConfig(
    availableTypes: [SearchByEnum.name, SearchByEnum.phone],
  );
}
