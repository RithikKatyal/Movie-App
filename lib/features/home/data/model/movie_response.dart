import 'package:movie_app/features/home/domain/entities/movie.dart';

class MovieResponse {
  final Dates? dates; // Optional: Only in "Now Playing"
  final int page;
  final List<MovieData> results;
  final int totalPages;
  final int totalResults;

  MovieResponse({
    this.dates,
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) {
    return MovieResponse(
      dates: json['dates'] != null ? Dates.fromJson(json['dates']) : null,
      page: json['page'] ?? 1,
      results: (json['results'] as List)
          .map((item) => MovieData.fromJson(item))
          .toList(),
      totalPages: json['total_pages'] ?? 0,
      totalResults: json['total_results'] ?? 0,
    );
  }
}

class Dates {
  final String maximum;
  final String minimum;

  Dates({
    required this.maximum,
    required this.minimum,
  });

  factory Dates.fromJson(Map<String, dynamic> json) {
    return Dates(
      maximum: json['maximum'] ?? "",
      minimum: json['minimum'] ?? "",
    );
  }
}

class MovieData {
  final int id;
  final String title;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final String releaseDate;
  final double voteAverage;
  final int voteCount;
  final double popularity;
  final String originalLanguage;
  final String originalTitle;
  final List<int> genreIds;
  final bool adult;
  final bool video;

  // ✅ New fields
  final List<String>? genres; // can be null if not provided
  final int? runtime;         // can be null if not provided

  MovieData({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.releaseDate,
    required this.voteAverage,
    required this.voteCount,
    required this.popularity,
    required this.originalLanguage,
    required this.originalTitle,
    required this.genreIds,
    required this.adult,
    required this.video,
    this.genres,
    this.runtime,
  });

  factory MovieData.fromJson(Map<String, dynamic> json) {
    return MovieData(
      id: json['id'] ?? 0,
      title: json['title'] ?? "",
      overview: json['overview'] ?? "",
      posterPath: json['poster_path'] ?? "",
      backdropPath: json['backdrop_path'] ?? "",
      releaseDate: json['release_date'] ?? "",
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
      voteCount: json['vote_count'] ?? 0,
      popularity: (json['popularity'] ?? 0).toDouble(),
      originalLanguage: json['original_language'] ?? "",
      originalTitle: json['original_title'] ?? "",
      genreIds: List<int>.from(json['genre_ids'] ?? []),
      adult: json['adult'] ?? false,
      video: json['video'] ?? false,
      genres: json['genres'] != null
          ? List<String>.from((json['genres'] as List)
          .map((g) => g['name'].toString()))
          : null,
      runtime: json['runtime'], // will be null if field not present
    );
  }

  Movie toDomain() {
    return Movie(
      id: id,
      title: title,
      overview: overview,
      posterPath: posterPath,
      backdropPath: backdropPath,
      releaseDate: releaseDate,
      voteAverage: voteAverage,
      voteCount: voteCount,
      popularity: popularity,
      originalLanguage: originalLanguage,
      originalTitle: originalTitle,
      genreIds: genreIds,
      adult: adult,
      video: video,
      genres: genres,
      runtime: runtime,
    );
  }

  String get posterUrl =>
      posterPath.isNotEmpty ? "https://image.tmdb.org/t/p/w500$posterPath" : "";

  String get backdropUrl => backdropPath.isNotEmpty
      ? "https://image.tmdb.org/t/p/w500$backdropPath"
      : "";
}

