import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../lang/app_localizations.dart';
import '../search_system/search_config.dart';
import '../search_system/search_menu_content.dart';
import '../search_system/searchable_interface.dart';

extension LocalizationExtensions on BuildContext {
  AppLocalizations? get loc => AppLocalizations.of(this);

  String get languageCode => Localizations.localeOf(this).languageCode;

  bool get isArabicLanguage => languageCode == 'ar';

  void showSearchMenu<T extends Searchable>({
    SearchConfig config = SearchConfig.defaultConfig,
  }) {
    final searchable = read<T>();

    showModalBottomSheet(
      context: this,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) =>
          SearchMenuContent<T>(searchable: searchable, config: config),
    );
  }
}


