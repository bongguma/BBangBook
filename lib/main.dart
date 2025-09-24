import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'src/app.dart';
import 'src/config/environment.dart';
import 'src/config/firebase/firebase_config.dart';
import 'src/settings/settings_controller.dart';
import 'src/settings/settings_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 네이티브에서 flavor 정보 가져오기
  String? env =
      await const MethodChannel('flavor').invokeMethod<String>('getFlavor');

  // Environment 설정 (Firebase 초기화 전에 먼저 설정)
  Environment.fromFlavor(env);

  debugPrint(
      '🚀 App starting with environment: ${Environment.instance.flavor}');

  // Firebase 초기화 (환경 설정 후 실행)
  await FirebaseConfig.initialize();

  // Set up the SettingsController, which will glue user settings to multiple
  // Flutter Widgets.
  final settingsController = SettingsController(SettingsService());

  // Load the user's preferred theme while the splash screen is displayed.
  // This prevents a sudden theme change when the app is first displayed.
  await settingsController.loadSettings();

  runApp(
    MyApp(
      settingsController: settingsController,
      environment: Environment.instance,
    ),
  );
}
