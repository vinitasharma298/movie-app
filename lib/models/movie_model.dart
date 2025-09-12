class Movie {
  final String id;
  final String title;
  final String posterUrl;
  final double rating;
  final String description;
  final int duration;
  final List<String> genres;

  Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.rating,
    required this.description,
    required this.duration,
    required this.genres,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'],
      posterUrl: json['poster_url'],
      rating: (json['rating'] as num).toDouble(),
      description: json['description'],
      duration: json['duration'],
      genres: List<String>.from(json['genres']),
    );
  }
}
