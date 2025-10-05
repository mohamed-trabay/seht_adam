import 'package:flutter/material.dart';
import 'package:unique_supplement/core/localization/app_localizations.dart';
import 'package:unique_supplement/core/utiles/app_colors.dart';

class FilterCheckboxes extends StatelessWidget {
  final bool discounted;
  final bool inStock;
  final ValueChanged<bool> onChangedDiscounted;
  final ValueChanged<bool> onChangedInStock;

  const FilterCheckboxes({
    super.key,
    required this.discounted,
    required this.inStock,
    required this.onChangedDiscounted,
    required this.onChangedInStock,
  });

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return Column(
      children: [
        CheckboxListTile(
          activeColor: AppColors.corePrimary,
          value: discounted,
          onChanged: (val) => onChangedDiscounted(val!),
          title: Text(lang.onlySale),
          controlAffinity: ListTileControlAffinity.trailing,
        ),
        CheckboxListTile(
          activeColor: AppColors.corePrimary,
          value: inStock,
          onChanged: (val) => onChangedInStock(val!),
          title: Text(lang.onStock),
          controlAffinity: ListTileControlAffinity.trailing,
        ),
      ],
    );
  }
}
