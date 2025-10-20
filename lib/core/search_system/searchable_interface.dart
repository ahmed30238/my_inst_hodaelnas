import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../enums/search_by_enum.dart';
import '../theme/colors/main_colors.dart';
import '../theme/text_styles.dart/styles.dart';

abstract class Searchable {
  String get currentSearchType;

  TextEditingController get searchController;

  void changeSearchType(String type);

  void executeSearch(BuildContext context);

  bool canSearch() => searchController.text.isNotEmpty;
}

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

extension SearchMenuExtension on BuildContext {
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
          _SearchMenuContent<T>(searchable: searchable, config: config),
    );
  }
}

class _SearchMenuContent<T extends Searchable> extends StatelessWidget {
  final T searchable;
  final SearchConfig config;

  const _SearchMenuContent({required this.searchable, required this.config});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            config.title,
            style:
                config.titleStyle ?? MainTextStyle.boldTextStyle(fontSize: 18),
          ),
          16.ph,

          ...config.availableTypes.map(
            (type) => _buildSearchOption(context, type),
          ),

          16.ph,
        ],
      ),
    );
  }

  Widget _buildSearchOption(BuildContext context, SearchByEnum searchType) {
    final isSelected = searchable.currentSearchType == searchType.requestValue;
    final primaryColor = config.primaryColor ?? MainColors.primary;

    return ListTile(
      leading: Icon(searchType.icon, color: isSelected ? primaryColor : null),
      title: Text(
        searchType.title,
        style: config.optionStyle ?? MainTextStyle.boldTextStyle(fontSize: 14),
      ),
      trailing: isSelected ? Icon(Icons.check, color: primaryColor) : null,
      onTap: () {
        _handleSearchTypeSelection(context, searchType.requestValue);
      },
    );
  }

  void _handleSearchTypeSelection(BuildContext context, String type) {
    searchable.changeSearchType(type);
    searchable.searchController.clear();
    back(context);
    // searchable.executeSearch(context);
  }
}
