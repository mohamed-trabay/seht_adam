// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:unique_supplement/core/localization/app_localizations.dart';
import 'package:unique_supplement/core/utiles/app_router.dart';
import 'package:unique_supplement/core/utiles/assets.dart';
import 'package:unique_supplement/core/utiles/styles.dart';
import 'package:unique_supplement/features/home/presentation/viwes/widgets/custom_buttom.dart';

class CustomBannerColumn extends StatelessWidget {
  const CustomBannerColumn({
    super.key,
    this.imagePath,
    this.bannerText,
    this.bannerText1,
    this.buttonText,
    this.onPressed,
  });

  final String? imagePath;
  final String? bannerText;
  final String? bannerText1;
  final String? buttonText;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Column(
          children: [
            Text(
              bannerText ?? lang.banner1,
              textAlign: TextAlign.center,
              style: Styles.textStyle22.copyWith(
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    offset: const Offset(0, 2),
                    blurRadius: 8,
                    color: Colors.black.withOpacity(0.15),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              bannerText1 ?? lang.banner11,
              textAlign: TextAlign.center,
              style: Styles.textStyle12.copyWith(
                fontWeight: FontWeight.w400,
                color: Colors.grey[700],
                shadows: [
                  Shadow(
                    offset: const Offset(0, 1),
                    blurRadius: 6,
                    color: Colors.black.withOpacity(0.1),
                  ),
                ],
              ),
            ),
          ],
        ),

        SizedBox(height: 12.h),

        Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: CustomButton(
            height: 35.h,
            title: buttonText ?? lang.banner11Button,
            onPressed:
                onPressed ??
                () {
                  GoRouter.of(context).push(AppRouter.kStoreView);
                },
          ),
        ),

        SizedBox(height: 16.h),

        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
                spreadRadius: 2,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Image.asset(
              imagePath ?? AssetsData.bannar2,
              width: double.infinity,
              height: 180.h,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
}
