import 'package:flutter/material.dart';
import 'package:unique_supplement/core/utiles/notification_service.dart';
import 'package:unique_supplement/core/utiles/service_locator.dart';
import 'package:unique_supplement/my_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();

  await NotificationService.scheduleDailyNotification();

  setupServiceLocator();

  runApp(const SehtAdam());
}
