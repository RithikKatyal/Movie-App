import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/core/db/app_database.dart';

class MovieEntity {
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
  final List<int>? genreIds;
  final int? runtime;
  final List<String>? genres;
  final String? tagline;
  final String? homepage;
  final bool adult;
  final bool video;
  final String category;

  MovieEntity({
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
    this.runtime,
    this.genres,
    this.tagline,
    this.homepage,
    this.adult = false,
    this.video = false,
    required this.category,
  });

  /// Convert entity to domain model
  Movie toDomain() =>
      Movie(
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
        runtime: runtime,
        genres: genres,
        tagline: tagline,
        homepage: homepage,
        adult: adult,
        video: video,
      );

  /// Create entity from domain model
  static MovieEntity fromDomain(Movie movie, {required String category}) =>
      MovieEntity(
        id: movie.id,
        title: movie.title,
        overview: movie.overview,
        posterPath: movie.posterPath,
        backdropPath: movie.backdropPath,
        releaseDate: movie.releaseDate,
        voteAverage: movie.voteAverage,
        voteCount: movie.voteCount,
        popularity: movie.popularity,
        originalLanguage: movie.originalLanguage,
        originalTitle: movie.originalTitle,
        genreIds: movie.genreIds,
        runtime: movie.runtime,
        genres: movie.genres,
        tagline: movie.tagline,
        homepage: movie.homepage,
        adult: movie.adult ?? false,
        video: movie.video ?? false,
        category: category,
      );

  /// Convert entity to Drift companion for insertion into DB
  MoviesCompanion toCompanion() =>
      MoviesCompanion(
        id: Value(id),
        title: Value(title),
        overview: Value(overview),
        posterPath: Value(posterPath),
        backdropPath: Value(backdropPath),
        releaseDate: Value(releaseDate),
        voteAverage: Value(voteAverage),
        voteCount: Value(voteCount),
        popularity: Value(popularity),
        originalLanguage: Value(originalLanguage),
        originalTitle: Value(originalTitle),
        genreIds: Value(genreIds != null ? jsonEncode(genreIds) : null),
        runtime: Value(runtime),
        genres: Value(genres != null ? jsonEncode(genres) : null),
        tagline: Value(tagline),
        homepage: Value(homepage),
        adult: Value(adult),
        video: Value(video),
        category: Value(category),
        lastUpdated: Value(DateTime
            .now()
            .millisecondsSinceEpoch),
      );

  factory MovieEntity.fromDb(Movy row) {
    return MovieEntity(
      id: row.id,
      title: row.title,
      overview: row.overview,
      posterPath: row.posterPath,
      backdropPath: row.backdropPath,
      releaseDate: row.releaseDate,
      voteAverage: row.voteAverage,
      voteCount: row.voteCount,
      popularity: row.popularity,
      originalLanguage: row.originalLanguage,
      originalTitle: row.originalTitle,
      genreIds: row.genreIds != null
          ? List<int>.from(jsonDecode(row.genreIds!))
          : null,
      runtime: row.runtime,
      genres: row.genres != null
          ? List<String>.from(jsonDecode(row.genres!))
          : null,
      tagline: row.tagline,
      homepage: row.homepage,
      adult: row.adult,
      video: row.video,
      category: row.category,
    );
  }
}
