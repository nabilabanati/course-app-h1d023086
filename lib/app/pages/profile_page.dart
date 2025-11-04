import 'package:flutter/material.dart';
import 'package:course_app/widgets/custom_bottom_nav.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {"icon": Icons.card_membership, "title": "Sertifikat Saya"},
      {"icon": Icons.history, "title": "Riwayat Pembayaran"},
      {"icon": Icons.settings, "title": "Pengaturan Akun"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profil Saya",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
      ),
      bottomNavigationBar: CustomBottomNav(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.indigo,
            child: Icon(Icons.person, color: Colors.white, size: 60),
          ),
          const SizedBox(height: 10),
          const Text("Nabila Rizki Banati",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text("Poin: 2000"),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.separated(
              itemCount: menuItems.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) => ListTile(
                leading: Icon(menuItems[index]["icon"] as IconData, color: Colors.indigo),
                title: Text(menuItems[index]["title"] as String),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
