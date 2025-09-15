import 'package:movie_app/features/home/domain/entities/movie.dart';

abstract class WishlistRepository {
  Future<void> addToWishlist(Movie movie);
  Future<void> removeFromWishlist(int movieId);
  Future<List<Movie>> getWishlist();
  Future<bool> isInWishlist(int movieId);
}
