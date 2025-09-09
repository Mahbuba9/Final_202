import 'package:flutter/material.dart';
import '../auth/auth_services.dart';
import 'notes_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthServices();
    final uid = authService.getCurrentUserUid();

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("User UID: $uid", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const NotesPage()));
              },
              child: const Text("Go to Notes"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                await authService.signOut();
                Navigator.pop(context);
              },
              child: const Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
