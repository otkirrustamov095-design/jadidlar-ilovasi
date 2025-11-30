import 'package:flutter/material.dart';
import '../../models/jadid.dart';
import 'package:photo_view/photo_view.dart';

class BiographyPage extends StatelessWidget {
  final Jadid jadid;
  const BiographyPage({super.key, required this.jadid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(jadid.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Hero(
            tag: 'img_${jadid.id}',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(jadid.image, height: 260, width: double.infinity, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 12),
          Text(jadid.short, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Text(jadid.bio),
          const SizedBox(height: 16),
          const Text('Asarlari', style: TextStyle(fontWeight: FontWeight.bold)),
          ...jadid.works.map((w) => ListTile(title: Text(w))).toList(),
          const SizedBox(height: 12),
          const Text('Fotosuratlar', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: jadid.photos.length,
              itemBuilder: (c, i) {
                final p = jadid.photos[i];
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: GestureDetector(
                    onTap: () => _openPhoto(context, p),
                    child: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.asset(p, width: 160, height: 120, fit: BoxFit.cover)),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  void _openPhoto(BuildContext context, String path) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(), body: PhotoView(imageProvider: AssetImage(path)))));
  }
}
