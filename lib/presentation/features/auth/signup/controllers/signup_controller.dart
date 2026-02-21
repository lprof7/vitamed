import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../data/auth/repositories/auth_repository.dart';
import '../../../../../data/auth/models/user_model.dart';
import '../../../../../core/routes/app_routes.dart';

class SignupController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxBool isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> signup() async {
    if (firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        heightController.text.isEmpty ||
        weightController.text.isEmpty) {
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

      // 1. Create user in Firebase Auth
      final userCredential = await _authRepository.register(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      // 2. Create user model
      final newUser = UserModel(
        uid: userCredential.user!.uid,
        email: emailController.text.trim(),
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        height: double.tryParse(heightController.text.trim()) ?? 0.0,
        weight: double.tryParse(weightController.text.trim()) ?? 0.0,
      );

      // 3. Save user details to Firestore
      await _authRepository.saveUserDetails(newUser);

      Get.offAllNamed(AppRoutes.home);

      Get.snackbar(
        'success'.tr,
        'signup_success'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'error'.tr,
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void goToLogin() {
    Get.back();
  }
}
