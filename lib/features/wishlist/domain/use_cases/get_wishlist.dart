import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/wishlist/domain/repository/wishlist_repository.dart';

class GetWishlist {
  final WishlistRepository repository;
  GetWishlist(this.repository);

  Future<List<Movie>> call() => repository.getWishlist();
}