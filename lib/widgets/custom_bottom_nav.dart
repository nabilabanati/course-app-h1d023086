import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:course_app/app/controllers/nav_controller.dart';
  
class CustomBottomNav extends StatelessWidget {
  final NavController navC = Get.put(NavController());

  CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => BottomNavigationBar(
      currentIndex: navC.currentIndex.value,
      onTap: navC.changePage,
      selectedItemColor: Colors.indigo,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ],
    ));
  }
}
