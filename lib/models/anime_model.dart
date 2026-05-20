class Anime {
  final String id;
  final String title;
  final String description;
  final String posterImage;
  final String ageRating;
  final int? episodeCount;
  final String averageRating;

  Anime({
    required this.id,
    required this.title,
    required this.description,
    required this.posterImage,
    required this.ageRating,
    required this.episodeCount,
    required this.averageRating,
  });

  factory Anime.fromJson(Map<String, dynamic> json) {
    final attributes = json['attributes'] ?? {};
    return Anime(
      id: json['id'] ?? '',
      title:
          attributes['titles']?['en_jp'] ??
          attributes['canonicalTitle'] ??
          'Unknown Title',
      description: attributes['synopsis'] ?? 'No Description',
      posterImage:
          attributes['posterImage']?['small'] ??
          attributes['posterImage']?['original'] ??
          '',
      ageRating: attributes['ageRating'] ?? 'N/A',
      episodeCount: attributes['episodeCount'],
      averageRating: attributes['averageRating'] ?? '0.0',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'posterImage': posterImage,
      'ageRating': ageRating,
      'episodeCount': episodeCount,
      'averageRating': averageRating,
    };
  }
}
