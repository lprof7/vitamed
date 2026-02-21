import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../data/auth/repositories/auth_repository.dart';
import '../../../../../core/routes/app_routes.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxBool isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        'error'.tr,
        'fill_all_fields'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      await _authRepository.login(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      Get.offAllNamed(AppRoutes.home);

      Get.snackbar(
        'success'.tr,
        'login_success'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'error'.tr,
        e.toString(), // In a real app, parse this error for user-friendly messages
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void goToSignup() {
    Get.toNamed(AppRoutes.signup);
  }
}
