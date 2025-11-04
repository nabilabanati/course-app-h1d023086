import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';

class CourseDetailPage extends StatelessWidget {
  const CourseDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = [
      "Pengenalan Flutter",
      "Membuat Layout Dasar",
      "Navigasi Antar Halaman",
      "State Management",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Course Detail",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.indigo.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Image.asset(
                'assets/icons/images/flutter.png',
                width: 120,
                height: 120,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text("Flutter untuk Pemula",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const Text("Instruktur: Andi Prasetyo"),
          const SizedBox(height: 10),
          const Text(
            "Belajar dasar Flutter dengan konsep layout, widget, dan navigasi untuk membangun aplikasi mobile modern.",
            textAlign: TextAlign.justify,
          ),
          const SizedBox(height: 20),
          const Text("Daftar Modul",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...modules.map((m) => ListTile(
                leading: const Icon(Icons.book),
                title: Text(m),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Get.toNamed(AppRoutes.coursePlayer),
              )),
        ]),
      ),
    );
  }
}
