import 'package:flutter/material.dart';
import 'package:unique_supplement/core/localization/app_localizations.dart';
import 'package:unique_supplement/core/utiles/app_colors.dart';

class SortBySection extends StatelessWidget {
  final String sortBy;
  final ValueChanged<String?> onChanged;

  const SortBySection({
    super.key,
    required this.sortBy,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            lang.sortBy,

            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        RadioListTile(
          activeColor: AppColors.corePrimary,
          value: 'default',
          groupValue: sortBy,
          onChanged: onChanged,
          title: Text(lang.defaultSorting),
        ),
        RadioListTile(
          activeColor: AppColors.corePrimary,
          value: 'popular',
          groupValue: sortBy,
          onChanged: onChanged,
          title: Text(lang.popularity),
        ),
        RadioListTile(
          activeColor: AppColors.corePrimary,
          value: 'topPriced',
          groupValue: sortBy,
          onChanged: onChanged,
          title: Text(lang.highPrice),
        ),
        RadioListTile(
          activeColor: AppColors.corePrimary,
          value: 'newest',
          groupValue: sortBy,
          onChanged: onChanged,
          title: Text(lang.newestFirst),
        ),
      ],
    );
  }
}
