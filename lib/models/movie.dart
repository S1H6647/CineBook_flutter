enum MovieStatus {
  showing('Now Showing'),
  upcoming('Coming Soon');

  const MovieStatus(this.label);
  final String label;
}

class Movie {
  const Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.genres,
    required this.duration,
    required this.rating,
    required this.releaseDate,
    required this.status,
    this.featured = false,
  });
  final String id, title, description;
  final List<String> genres;
  final Duration duration;
  final double rating;
  final DateTime releaseDate;
  final MovieStatus status;
  final bool featured;
  String get poster => 'assets/movies/$id.jpg';
  String get backdrop => 'assets/movies/$id-wide.jpg';
  String get runtime =>
      '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';
}
