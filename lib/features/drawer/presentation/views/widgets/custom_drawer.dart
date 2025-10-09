import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:unique_supplement/core/localization/app_localizations.dart';
import 'package:unique_supplement/core/utiles/app_router.dart';
import 'package:unique_supplement/core/utiles/assets.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Center(
            child: Image.asset(
              Theme.of(context).brightness == Brightness.dark
                  ? AssetsData.darklogo
                  : AssetsData.logo,
              width: 150.w,
              height: 150.h,
              fit: BoxFit.contain,
            ),
          ),
          const Divider(
            thickness: 1,
            color: Colors.grey,
            endIndent: 20,
            indent: 20,
          ),

          ListTile(
            leading: const Icon(Icons.account_circle),
            title: Text(lang.profile),
            onTap: () {
              GoRouter.of(context).push(AppRouter.kPrpfielView);
            },
          ),

          ListTile(
            leading: const Icon(Icons.settings),
            title: Text(lang.settings),
            onTap: () {
              GoRouter.of(context).push(AppRouter.ksettingsView);
            },
          ),

          ListTile(
            leading: const Icon(Icons.help_outline),
            title: Text(lang.help),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          const Divider(
            thickness: 1,
            color: Colors.grey,
            endIndent: 20,
            indent: 20,
          ),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text(lang.logout, style: const TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
              _showLogoutDialog(context);
            },
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(lang.logout),
            content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إلغاء'),
              ),
              TextButton(
                onPressed: () async {
                  Navigator.pop(context); // إغلاق الـ Dialog

                  await FirebaseAuth.instance.signOut();

                  // ignore: use_build_context_synchronously
                  GoRouter.of(context).pushReplacement(AppRouter.ksignInView);
                },
                child: const Text('تأكيد', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
    );
  }
}
