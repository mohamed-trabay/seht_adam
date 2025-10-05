import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unique_supplement/core/utiles/app_strings.dart';
import 'package:unique_supplement/core/widgets/custom_app_bar.dart';
import 'package:unique_supplement/features/drawer/presentation/views/widgets/language_button.dart';
import 'package:unique_supplement/features/drawer/presentation/views/widgets/theme_button.dart';

class SettingsViewBody extends StatefulWidget {
  const SettingsViewBody({super.key});

  @override
  State<SettingsViewBody> createState() => _SettingsViewBodyState();
}

class _SettingsViewBodyState extends State<SettingsViewBody> {
  String _currentLanguage = 'ar';

  @override
  void initState() {
    super.initState();
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    // TODO: Load saved language from SharedPreferences
    // final prefs = await SharedPreferences.getInstance();
    // setState(() {
    //   _currentLanguage = prefs.getString('language') ?? 'ar';
    // });
  }

  Future<void> _saveLanguage(String language) async {
    // TODO: Save language to SharedPreferences
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.setString('language', language);

    setState(() {
      _currentLanguage = language;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.0.r),
      child: Column(
        children: [
          CustomAppBar(title: AppStrings.settings),
          SizedBox(height: 20.h),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  LanguageButton(
                    currentLanguage: _currentLanguage,
                    onLanguageChanged: _saveLanguage,
                  ),

                  SizedBox(height: 20.h),

                  const ThemeButton(),

                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
