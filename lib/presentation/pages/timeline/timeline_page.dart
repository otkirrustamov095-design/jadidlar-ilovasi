import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TimelinePage extends StatelessWidget {
  const TimelinePage({super.key});

  @override
  Widget build(BuildContext context) {
    final timeline = Provider.of<List<Map<String, dynamic>>>(context);

    if (timeline.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Timeline")),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: timeline.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = timeline[index];

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  item['year'].toString().substring(0, 2),
                ),
              ),
              title: Text(item['year'].toString()),
              subtitle: Text(item['text'].toString()),
            ),
          );
        },
      ),
    );
  }
}
