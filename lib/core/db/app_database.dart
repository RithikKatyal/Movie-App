import 'dart:io';
import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:movie_app/core/db/movie_entity.dart';
import 'package:movie_app/core/db/wishlist_entity.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
part 'app_database.g.dart';

@DriftDatabase(tables: [Movies, Wishlist])
class AppDatabase extends _$AppDatabase {
  // Constructor
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // Insert multiple movies
  Future<void> insertMovies(List<MoviesCompanion> entries) async {
    await batch((batch) {
      batch.insertAll(movies, entries, mode: InsertMode.insertOrReplace);
    });
  }

  // Get movies by category
  Future<List<Movie>> getMoviesByCategory(String category) {
    return (select(movies)..where((tbl) => tbl.category.equals(category)))
        .map((row) => Movie(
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
    ))
        .get();
  }

  // Get all movies
  Future<List<Movie>> getAllMovies() {
    return select(movies)
        .map((row) => Movie(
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
    ))
        .get();
  }

  // Delete movies by category
  Future<void> deleteMoviesByCategory(String category) async {
    await (delete(movies)..where((tbl) => tbl.category.equals(category))).go();
  }

  Future<void> addToWishlist(WishlistCompanion entry) =>
      into(wishlist).insertOnConflictUpdate(entry);

  Future<void> removeFromWishlist(int id) async =>
      (delete(wishlist)..where((tbl) => tbl.id.equals(id))).go();

  Future<List<WishlistData>> getWishlist() => select(wishlist).get();

  Stream<List<WishlistData>> watchWishlist() => select(wishlist).watch();
}

// Helper function to open file-based database
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'movies.sqlite'));
    return NativeDatabase(file);
  });
}
