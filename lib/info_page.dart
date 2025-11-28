import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Info Aplikasi"),
        backgroundColor: Color(0xFF0A4D68),
      ),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "Aplikasi ini dibuat untuk praktikum Flutter.\n"
          "Fitur: Login, Register, Session, Dashboard, Profil, dan Data List.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
