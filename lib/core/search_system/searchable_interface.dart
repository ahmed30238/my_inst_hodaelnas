import 'package:flutter/material.dart';

abstract class Searchable {
  String get currentSearchType;

  TextEditingController get searchController;

  void changeSearchType(String type);

  void executeSearch(BuildContext context);

  bool canSearch() => searchController.text.isNotEmpty;
}

