  import 'package:flutter/material.dart';
  import 'package:get/get.dart';
  import 'package:flutter_svg/flutter_svg.dart';
  import '../routes/app_routes.dart';

  class OnboardingPage extends StatelessWidget {
    const OnboardingPage({super.key});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: PageView(
          children: const [
            OnboardSlide(
              title: 'Belajar Kapan Saja',
              description: 'Akses kursus favoritmu di mana saja dan kapan saja.',
              imagePath: 'assets/icons/study.svg',
            ),
            OnboardSlide(
              title: 'Instruktur Profesional',
              description: 'Dapatkan materi dari pengajar berpengalaman.',
              imagePath: 'assets/icons/teach.svg',
            ),
            OnboardSlide(
              title: 'Yuk Mulai Sekarang!',
              description: 'Tingkatkan kemampuanmu bersama kami.',
              imagePath: 'assets/icons/play.svg',
            ),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(20),
          child: ElevatedButton(
            onPressed: () => Get.offAllNamed(AppRoutes.home),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("Mulai Belajar", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      );
    }
  }

  class OnboardSlide extends StatelessWidget {
    final String title, description;
    final String imagePath;

    const OnboardSlide({
      super.key,
      required this.title,
      required this.description,
      required this.imagePath,
    });

    @override
    Widget build(BuildContext context) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(imagePath, width: 120, height: 120),
          const SizedBox(height: 30),
          Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Text(description, textAlign: TextAlign.center),
          ),
        ],
      );
    }
  }
