import 'package:get/get.dart';
import 'package:scube_tech/app/modules/auth/login_view.dart';
import 'package:scube_tech/app/modules/dashboard/dashboard_view.dart';
import 'package:scube_tech/app/modules/splash/splash_view.dart';

class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const dashboard = '/dashboard';
}

class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashView()),
    GetPage(name: AppRoutes.login, page: () => const LoginView()),
    // GetPage(name: AppRoutes.register, page: () => const RegisterView()),
    // GetPage(name: AppRoutes.forgotPassword, page: () => const ForgotPasswordView()),
    GetPage(name: AppRoutes.dashboard, page: () => const DashboardView()),
  ];
}
