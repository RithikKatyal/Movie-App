import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/wishlist/domain/repository/wishlist_repository.dart';

class AddToWishlistUseCase {
  final WishlistRepository repository;
  AddToWishlistUseCase(this.repository);

  Future<void> call(Movie movie) => repository.addToWishlist(movie);
}


