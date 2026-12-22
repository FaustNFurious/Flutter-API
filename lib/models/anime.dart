class Anime {
  const Anime({
    required this.title,
    this.synopsis,
    this.imageUrl,
  });

  final String title;
  final String? synopsis;
  final String? imageUrl;

  factory Anime.fromJson(Map<String, dynamic> json) {
    final images = json['images'];
    final jpg = images is Map<String, dynamic> ? images['jpg'] : null;
    final imageUrl =
        jpg is Map<String, dynamic> ? jpg['image_url'] as String? : null;

    return Anime(
      title: json['title'] as String? ?? 'Titolo non disponibile',
      synopsis: json['synopsis'] as String?,
      imageUrl: imageUrl,
    );
  }
}
