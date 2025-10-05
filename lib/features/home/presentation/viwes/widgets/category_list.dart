import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unique_supplement/core/utiles/static_categories.dart';

import 'package:unique_supplement/features/home/presentation/viwes/widgets/category_card.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = StaticCategories.getCategories(context);

    return SizedBox(
      height: 77.h,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(left: 18.0.w),
            child: CategoryCard(
              imgUrl: categories[index]["image"]!,
              tittle: categories[index]["name"]!,
            ),
          );
        },
      ),
    );
  }
}
