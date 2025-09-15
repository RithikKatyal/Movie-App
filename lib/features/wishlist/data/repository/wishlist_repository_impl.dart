import 'package:movie_app/core/db/app_database.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/wishlist/data/mappers/wishlist_mapper.dart';
import 'package:movie_app/features/wishlist/domain/repository/wishlist_repository.dart';



class WishlistRepositoryImpl implements WishlistRepository {
  final AppDatabase db;

  WishlistRepositoryImpl(this.db);

  @override
  Future<void> addToWishlist(Movie movie) async {
    final companion = movie.toWishlistCompanion();
    await db.into(db.wishlist).insertOnConflictUpdate(companion);
  }

  @override
  Future<void> removeFromWishlist(int movieId) async {
    await (db.delete(db.wishlist)..where((tbl) => tbl.id.equals(movieId))).go();
  }

  @override
  Future<List<Movie>> getWishlist() async {
    final rows = await db.select(db.wishlist).get();
    return rows.map(WishlistMapper.fromWishlistDb).toList();
  }

  @override
  Future<bool> isInWishlist(int movieId) async {
    final query =
    await (db.select(db.wishlist)..where((tbl) => tbl.id.equals(movieId)))
        .getSingleOrNull();
    return query != null;
  }
}
