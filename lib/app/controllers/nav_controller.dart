import 'package:get/get.dart';
import '../routes/app_routes.dart';

class NavController extends GetxController {
  var currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
    switch (index) {
      case 0:
        Get.offAllNamed(AppRoutes.home);
        break;
      case 1:
        Get.toNamed(AppRoutes.profile);
        break;
    }
  }
}
