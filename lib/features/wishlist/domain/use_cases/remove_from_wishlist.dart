import 'package:movie_app/features/wishlist/domain/repository/wishlist_repository.dart';

class RemoveFromWishlistUseCase {
  final WishlistRepository repository;
  RemoveFromWishlistUseCase(this.repository);

  Future<void> call(int movieId) => repository.removeFromWishlist(movieId);
}