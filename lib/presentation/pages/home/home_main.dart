import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../domain/models/jadid.dart';
import '../../widgets/jadid_card.dart';

class HomeMain extends StatelessWidget {
  const HomeMain({super.key});

  @override
  Widget build(BuildContext context) {
    final jadids = Provider.of<List<Jadid>>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Jadidlar 360°")),
      body: jadids.isEmpty
          ? const Center(child: Text("Ma’lumot topilmadi"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: jadids.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: JadidCard(jadid: jadids[index]),
              ),
            ),
    );
  }
}
