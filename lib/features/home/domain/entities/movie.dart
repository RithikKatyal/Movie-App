class Movie {
  final int id;
  final String title;
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final String? releaseDate;
  final double? voteAverage;
  final int? voteCount;
  final double? popularity;
  final String? originalLanguage;
  final String? originalTitle;
  final List<int>? genreIds; // For list views
  final bool? adult;
  final bool? video;
  final int? runtime; // Only available in detail API
  final List<String>? genres; // For detail page
  final String? tagline;      // For detail page
  final String? homepage;     // For detail page

  const Movie({
    required this.id,
    required this.title,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.releaseDate,
    this.voteAverage,
    this.voteCount,
    this.popularity,
    this.originalLanguage,
    this.originalTitle,
    this.genreIds,
    this.adult,
    this.video,
    this.runtime,
    this.genres,
    this.tagline,
    this.homepage,
  });


  String get posterUrl =>
      (posterPath != null && posterPath!.isNotEmpty)
          ? "https://image.tmdb.org/t/p/w500$posterPath"
          : "";

  String get backdropUrl =>
      (backdropPath != null && backdropPath!.isNotEmpty)
          ? "https://image.tmdb.org/t/p/w500$backdropPath"
          : "";
}
