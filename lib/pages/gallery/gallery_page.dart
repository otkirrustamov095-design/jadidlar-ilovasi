import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});
  @override
  Widget build(BuildContext context) {
    final images = [
      'assets/images/turon_theatre.jpg',
      'assets/images/old_tashkent.jpg',
      'assets/images/jadid_newspaper.jpg',
      'assets/images/jadid_school.jpg',
      'assets/images/jadid_theatre.jpg',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Gallery')),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: images.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemBuilder: (context, i) {
          final p = images[i];
          return GestureDetector(
            onTap: () => _open(context, p),
            child: ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset(p, fit: BoxFit.cover)),
          );
        },
      ),
    );
  }

  void _open(BuildContext context, String path) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(), body: PhotoView(imageProvider: AssetImage(path)))));
  }
}
