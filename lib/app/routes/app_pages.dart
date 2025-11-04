import 'package:get/get.dart';
import '../pages/onboarding_page.dart';
import '../pages/home_page.dart';
import '../pages/course_detail_page.dart';
import '../pages/course_player_page.dart';
import '../pages/profile_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingPage()),
    GetPage(name: AppRoutes.home, page: () => const HomePage()),
    GetPage(name: AppRoutes.courseDetail, page: () => const CourseDetailPage()),
    GetPage(name: AppRoutes.coursePlayer, page: () => const CoursePlayerPage()),
    GetPage(name: AppRoutes.profile, page: () => const ProfilePage()),
  ];
}
