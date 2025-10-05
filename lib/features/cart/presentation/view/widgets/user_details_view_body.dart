import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unique_supplement/core/localization/app_localizations.dart';
import 'package:unique_supplement/core/widgets/custom_app_bar.dart';
import 'package:unique_supplement/features/cart/presentation/view/widgets/user_details_form.dart';

class UserDetailsViewBody extends StatelessWidget {
  const UserDetailsViewBody({super.key, required this.amount});
  final double amount;

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(20.0.r),
        child: Column(
          children: [
            CustomAppBar(title: lang.userInfo),
            SizedBox(height: 26.h),
            UserDetailsForm(amount: amount),
          ],
        ),
      ),
    );
  }
}
