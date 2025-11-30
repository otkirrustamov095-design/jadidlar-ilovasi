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
  final List<dynamic> timeline;

  Jadid({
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
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      born: json['born'] ?? 0,
      died: json['died'] ?? 0,
      short: json['short'] ?? '',
      bio: json['bio'] ?? '',
      image: json['image'] ?? '',
      works: List<String>.from(json['works'] ?? []),
      photos: List<String>.from(json['photos'] ?? []),
      timeline: json['timeline'] ?? [],
    );
  }
}
