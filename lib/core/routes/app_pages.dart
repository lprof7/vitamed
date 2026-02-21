import 'package:get/get.dart';
import '../../presentation/features/home/views/home_view.dart';
import '../../presentation/features/home/controllers/home_controller.dart';
import '../../presentation/features/auth/login/views/login_view.dart';
import '../../presentation/features/auth/login/controllers/login_controller.dart';
import '../../presentation/features/auth/signup/views/signup_view.dart';
import '../../presentation/features/auth/signup/controllers/signup_controller.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<HomeController>(() => HomeController());
      }),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LoginController>(() => LoginController());
      }),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SignupController>(() => SignupController());
      }),
    ),
  ];

  static String get initialRoute => AppRoutes.login;
}
