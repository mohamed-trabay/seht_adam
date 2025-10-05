import 'package:flutter/material.dart';
import 'package:unique_supplement/core/localization/app_localizations.dart';
import 'package:unique_supplement/core/utiles/assets.dart';

class StaticCategories {
  static List<Map<String, String>> getCategories(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return [
      {"image": AssetsData.category1, "name": lang.category1},
      {"image": AssetsData.category2, "name": lang.category2},
      {"image": AssetsData.category5, "name": lang.category5},
      {"image": AssetsData.category3, "name": lang.category3},
      {"image": AssetsData.category4, "name": lang.category4},
    ];
  }
}
