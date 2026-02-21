import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/bindings/initial_binding.dart';
import 'core/routes/app_pages.dart';
import 'presentation/shared/localization/app_translations.dart';
import 'presentation/shared/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const VitaMedApp());
}

class VitaMedApp extends StatelessWidget {
  const VitaMedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'VitaMed',
      debugShowCheckedModeBanner: false,

      // Theme Configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      // Localization Configuration
      translations: AppTranslations(),
      locale: const Locale('ar'),
      fallbackLocale: const Locale('en'),

      // Initial Bindings
      initialBinding: InitialBinding(),

      // Routes Configuration
      initialRoute: AppPages.initialRoute,
      getPages: AppPages.pages,
    );
  }
}
