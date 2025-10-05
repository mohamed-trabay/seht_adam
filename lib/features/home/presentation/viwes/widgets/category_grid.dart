import 'package:flutter/material.dart';
import 'package:unique_supplement/core/utiles/static_categories.dart';

import 'package:unique_supplement/features/home/presentation/viwes/widgets/category_card.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = StaticCategories.getCategories(context);

    return GridView.builder(
      shrinkWrap: true,

      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,

      itemBuilder: (context, index) {
        return CategoryCard(
          imgUrl: categories[index]["image"]!,
          tittle: categories[index]["name"]!,
        );
      },
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        childAspectRatio: 3 / 4,
      ),
    );
  }
}
