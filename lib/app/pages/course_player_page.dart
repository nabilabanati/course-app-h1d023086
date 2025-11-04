import 'package:flutter/material.dart';

class CoursePlayerPage extends StatelessWidget {
  const CoursePlayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final nextModules = [
      "Membuat Layout Dasar",
      "Navigasi Antar Halaman",
      "State Management",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Course Player",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.indigo.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset('assets/icons/images/teaching.jpg', fit: BoxFit.cover),
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        // play action: implement as needed
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black45,
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(Icons.play_circle_fill, size: 80, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text("Pengenalan Flutter",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text(
            "Materi ini membahas dasar framework Flutter, arsitektur, serta cara kerja hot reload.",
            textAlign: TextAlign.justify,
          ),
          const SizedBox(height: 20),
          const Text("Materi Selanjutnya",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...nextModules.map((m) => ListTile(
                leading: const Icon(Icons.play_arrow),
                title: Text(m),
              )),
        ]),
      ),
    );
  }
}
