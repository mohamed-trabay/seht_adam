import 'package:flutter/material.dart';
import 'package:unique_supplement/features/drawer/presentation/views/widgets/settings_view_body.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: SettingsViewBody()));
  }
}
