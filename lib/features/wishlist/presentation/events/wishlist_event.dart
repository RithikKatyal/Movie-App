import 'package:equatable/equatable.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';


abstract class WishlistEvent extends Equatable {
  const WishlistEvent();

  @override
  List<Object?> get props => [];
}

class LoadWishlist extends WishlistEvent {}

class AddToWishlist extends WishlistEvent {
  final Movie movie;
  const AddToWishlist(this.movie);

  @override
  List<Object?> get props => [movie];
}

class RemoveFromWishlist extends WishlistEvent {
  final int movieId;
  const RemoveFromWishlist(this.movieId);

  @override
  List<Object?> get props => [movieId];
}
