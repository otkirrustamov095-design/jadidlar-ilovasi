import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WorksPage extends StatelessWidget {
  const WorksPage({super.key});
  @override
  Widget build(BuildContext context) {
    final works = Provider.of<List<dynamic>>(context); // provided works list
    return Scaffold(
      appBar: AppBar(title: const Text('Asarlar')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: works.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final w = works[i] as Map<String, dynamic>;
          return Card(child: ListTile(title: Text(w['title']), subtitle: Text(w['author'])));
        },
      ),
    );
  }
}
