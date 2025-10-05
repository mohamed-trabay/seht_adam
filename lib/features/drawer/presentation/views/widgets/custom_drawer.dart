import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:unique_supplement/core/utiles/app_router.dart';
import 'package:unique_supplement/core/utiles/app_strings.dart';
import 'package:unique_supplement/core/utiles/assets.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Center(
            child: Image.asset(
              AssetsData.logo,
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
            title: const Text(AppStrings.profile),
            onTap: () {
              GoRouter.of(context).push(AppRouter.kPrpfielView);
            },
          ),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text(AppStrings.settings),
            onTap: () {
              GoRouter.of(context).push(AppRouter.ksettingsView);
            },
          ),

          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text(AppStrings.help),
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
            title: const Text(
              AppStrings.logout,
              style: TextStyle(color: Colors.red),
            ),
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
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text(AppStrings.logout),
            content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إلغاء'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('تأكيد', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
    );
  }
}
