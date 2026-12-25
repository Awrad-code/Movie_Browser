class ItemModel {
  const ItemModel({
    required this.id,
    required this.title,
    required this.overview,
    required this.rating,
    required this.releaseDate,
    this.posterPath,
    this.runtime,
  });

  final int id;
  final String title;
  final String overview;
  final double rating;
  final String releaseDate;
  final String? posterPath;
  final int? runtime; // only returned by /movie/{id}

  String? get posterUrl =>
      posterPath == null ? null : 'https://image.tmdb.org/t/p/w500$posterPath';

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? 'Untitled',
      overview: json['overview'] as String? ?? '',
      rating: (json['vote_average'] as num?)?.toDouble() ?? 0,
      releaseDate: json['release_date'] as String? ?? '',
      posterPath: json['poster_path'] as String?,
      runtime: json['runtime'] as int?,
    );
  }
}