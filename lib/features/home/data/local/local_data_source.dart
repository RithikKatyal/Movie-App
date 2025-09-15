import 'package:drift/drift.dart';
import 'package:movie_app/core/db/app_database.dart';
import 'package:movie_app/features/home/data/entity/movie_entity.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';

class LocalDataSource {
  final AppDatabase database;

  LocalDataSource(this.database);

  // Get movies by category (trending / now_playing)
  Future<List<Movie>> getMoviesByCategory(String category) async {
    final allMovies = await database.select(database.movies).get();
    print("All movies saved: ${allMovies.length}");

    final row = await database.select(database.movies).get();
    row.forEach((r) => print("Saved movie category: ${r.category}"));
    final rows = await (database.select(database.movies)
      ..where((tbl) => tbl.category.equals(category)))
        .get();

    return rows.map((row) => MovieEntity.fromDb(row).toDomain()).toList();
  }

  // Insert or update movies
  Future<void> saveMovies(List<Movie> movies, String category) async {
    final companions = movies
        .map((movie) => MovieEntity.fromDomain(movie, category: category).toCompanion())
        .toList();
    await database.batch((batch) {
      batch.insertAllOnConflictUpdate(database.movies, companions);
    });

    final allMovies = await database.select(database.movies).get();
    print("All movies saved: ${allMovies.length}");
    allMovies.forEach((row) => print("Movie: ${row.title}, Category: ${row.category}"));
  }

  // Get single movie by ID
  Future<Movie?> getMovieById(int id) async {
    final row = await (database.select(database.movies)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    return row != null ? MovieEntity.fromDb(row).toDomain() : null;
  }
}
