import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WorksPage extends StatelessWidget {
  const WorksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final works = Provider.of<List<Map<String, dynamic>>>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Asarlar")),
      body: works.isEmpty
          ? const Center(child: Text("Asarlar topilmadi"))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: works.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = works[index];

                return Card(
                  child: ListTile(
                    title: Text(item["title"]?.toString() ?? ""),
                    subtitle: Text(item["author"]?.toString() ?? ""),
                  ),
                );
              },
            ),
    );
  }
}
