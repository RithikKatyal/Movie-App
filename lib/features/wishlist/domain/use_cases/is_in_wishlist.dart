import 'package:movie_app/features/wishlist/domain/repository/wishlist_repository.dart';

class IsInWishlist {
  final WishlistRepository repository;
  IsInWishlist(this.repository);

  Future<bool> call(int movieId) => repository.isInWishlist(movieId);
}
