import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unique_supplement/core/utiles/assets.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        Theme.of(context).brightness == Brightness.dark
            ? AssetsData.darklogo
            : AssetsData.logo,
        width: 150.w,
        height: 150.h,
        fit: BoxFit.contain,
      ),
    );
  }
}
