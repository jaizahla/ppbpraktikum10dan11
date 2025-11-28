import 'package:flutter/material.dart';
import 'session_manager.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String username = "";

  @override
  void initState() {
    super.initState();
    loadSession();
  }

  void loadSession() async {
    final user = await SessionManager.getUsername(); // fix: ganti getUser() jadi getUsername()
    setState(() => username = user ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil"),
        backgroundColor: const Color(0xFF0A4D68),
      ),
      body: Center(
        child: Text(
          "Username kamu: $username",
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
