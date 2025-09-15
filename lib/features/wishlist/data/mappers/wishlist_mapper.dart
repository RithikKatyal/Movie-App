import 'dart:convert';

import 'package:movie_app/core/db/app_database.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:drift/drift.dart';
extension WishlistMapper on Movie {
  WishlistCompanion toWishlistCompanion() => WishlistCompanion(
    id: Value(id), // primary key
    title: Value(title ?? ""), // never null
    overview: Value(overview ?? ""),
    posterPath: Value(posterPath ?? ""),
    backdropPath: Value(backdropPath ?? ""),
    releaseDate: Value(releaseDate ?? ""),
    voteAverage: Value(voteAverage ?? 0.0),
    voteCount: Value(voteCount ?? 0),
    popularity: Value(popularity ?? 0.0),
    originalLanguage: Value(originalLanguage ?? ""),
    originalTitle: Value(originalTitle ?? ""),
    genreIds: Value(genreIds != null ? jsonEncode(genreIds) : "[]"),
    runtime: Value(runtime ?? 0),
    genres: Value(genres != null ? jsonEncode(genres) : "[]"),
    tagline: Value(tagline ?? ""),
    homepage: Value(homepage ?? ""),
    adult: Value(adult ?? false),
    video: Value(video ?? false),
    lastUpdated: Value(DateTime.now().millisecondsSinceEpoch),
  );

  static Movie fromWishlistDb(WishlistData row) {
    return Movie(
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
          ? (jsonDecode(row.genreIds!) as List<dynamic>).cast<int>()
          : [],
      runtime: row.runtime,
      genres: row.genres != null
          ? (jsonDecode(row.genres!) as List<dynamic>).cast<String>()
          : [],
      tagline: row.tagline,
      homepage: row.homepage,
      adult: row.adult,
      video: row.video,
    );
  }
}

