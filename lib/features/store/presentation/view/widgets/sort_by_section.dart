import 'package:flutter/material.dart';
import 'package:unique_supplement/core/utiles/app_colors.dart';
import 'package:unique_supplement/core/utiles/app_strings.dart';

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
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerRight,
          child: Text(
            AppStrings.sortBy,

            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        RadioListTile(
          activeColor: AppColors.corePrimary,
          value: 'default',
          groupValue: sortBy,
          onChanged: onChanged,
          title: const Text(AppStrings.defaultSorting),
        ),
        RadioListTile(
          activeColor: AppColors.corePrimary,
          value: 'popular',
          groupValue: sortBy,
          onChanged: onChanged,
          title: const Text(AppStrings.popularity),
        ),
        RadioListTile(
          activeColor: AppColors.corePrimary,
          value: 'topPriced',
          groupValue: sortBy,
          onChanged: onChanged,
          title: const Text(AppStrings.highPrice),
        ),
        RadioListTile(
          activeColor: AppColors.corePrimary,
          value: 'newest',
          groupValue: sortBy,
          onChanged: onChanged,
          title: const Text(AppStrings.newestFirst),
        ),
      ],
    );
  }
}
