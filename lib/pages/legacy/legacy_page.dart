import 'package:flutter/material.dart';

class LegacyPage extends StatelessWidget {
  const LegacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Jadid merosi")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text(
            "Behbudiy: Ta’lim — jamiyatni o‘zgartirish kaliti",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          SizedBox(height: 10),
          Text(
            "Fitratning milliy mafkura haqidagi fikrlari hozirgacha dolzarb bo‘lib qolmoqda.",
          ),
        ],
      ),
    );
  }
}
