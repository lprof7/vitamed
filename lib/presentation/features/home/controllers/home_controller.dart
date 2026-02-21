import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  // Observable variables
  final RxInt counter = 0.obs;
  final RxBool isLoading = false.obs;

  // Methods
  void incrementCounter() {
    counter.value++;
  }

  void toggleTheme() {
    Get.changeThemeMode(Get.isDarkMode ? ThemeMode.light : ThemeMode.dark);
  }

  void changeLanguage(String languageCode) {
    final locale = Locale(languageCode);
    Get.updateLocale(locale);
  }
}
