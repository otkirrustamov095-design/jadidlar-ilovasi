class Jadid {
  final String id;
  final String name;
  final int born;
  final int died;
  final String short;
  final String bio;
  final String image;
  final List<String> works;
  final List<String> photos;
  final List<Map<String, dynamic>> timeline;

  const Jadid({
    required this.id,
    required this.name,
    required this.born,
    required this.died,
    required this.short,
    required this.bio,
    required this.image,
    required this.works,
    required this.photos,
    required this.timeline,
  });

  factory Jadid.fromJson(Map<String, dynamic> json) {
    return Jadid(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      born: json['born'] is int
          ? json['born']
          : int.tryParse(json['born'].toString()) ?? 0,
      died: json['died'] is int
          ? json['died']
          : int.tryParse(json['died'].toString()) ?? 0,
      short: json['short']?.toString() ?? '',
      bio: json['bio']?.toString() ?? '',
      image: json['image']?.toString() ?? '',

      // List<String>
      works: (json['works'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          <String>[],

      // List<String>
      photos: (json['photos'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          <String>[],

      // List<Map>
      timeline: (json['timeline'] as List<dynamic>?)
              ?.map((e) => Map<String, dynamic>.from(e as Map))
              .toList() ??
          <Map<String, dynamic>>[],
    );
  }
}
