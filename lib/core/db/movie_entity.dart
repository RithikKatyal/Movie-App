import 'package:drift/drift.dart';

class Movies extends Table {

  @DataClassName('MovieTableData') // <--- Add this
  IntColumn get id => integer()(); // Movie ID from TMDB
  TextColumn get title => text()();
  TextColumn get overview => text().nullable()();
  TextColumn get posterPath => text().nullable()();
  TextColumn get backdropPath => text().nullable()();
  TextColumn get releaseDate => text().nullable()();
  RealColumn get voteAverage => real().nullable()();
  IntColumn get voteCount => integer().nullable()();
  RealColumn get popularity => real().nullable()();
  TextColumn get originalLanguage => text().nullable()();
  TextColumn get originalTitle => text().nullable()();
  TextColumn get genreIds => text().nullable()(); // Stored as JSON
  IntColumn get runtime => integer().nullable()();
  TextColumn get genres => text().nullable()(); // Stored as JSON for detail page
  TextColumn get tagline => text().nullable()();
  TextColumn get homepage => text().nullable()();
  BoolColumn get adult => boolean().withDefault(const Constant(false))();
  BoolColumn get video => boolean().withDefault(const Constant(false))();
  TextColumn get category => text()(); // trending / now_playing / search etc.
  IntColumn get lastUpdated => integer()(); // timestamp
  @override
  Set<Column> get primaryKey => {id};
}
