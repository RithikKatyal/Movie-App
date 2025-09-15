import 'package:movie_app/features/wishlist/domain/use_cases/add_to_wishlist.dart';
import 'package:movie_app/features/wishlist/domain/use_cases/get_wishlist.dart';
import 'package:movie_app/features/wishlist/domain/use_cases/is_in_wishlist.dart';
import 'package:movie_app/features/wishlist/domain/use_cases/remove_from_wishlist.dart';
import 'package:movie_app/features/wishlist/presentation/events/wishlist_event.dart';
import 'package:movie_app/features/wishlist/presentation/states/wishlist_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final AddToWishlistUseCase addToWishlist;
  final RemoveFromWishlistUseCase removeFromWishlist;
  final GetWishlist getWishlist;
  final IsInWishlist isInWishlist;

  WishlistBloc({
    required this.addToWishlist,
    required this.removeFromWishlist,
    required this.getWishlist,
    required this.isInWishlist,
  }) : super(WishlistInitial()) {
    on<LoadWishlist>((event, emit) async {
      emit(WishlistLoading());
      final movies = await getWishlist();
      emit(WishlistLoaded(movies));
    });

    on<AddToWishlist>((event, emit) async {
      await addToWishlist(event.movie);
      add(LoadWishlist());
    });

    on<RemoveFromWishlist>((event, emit) async {
      await removeFromWishlist(event.movieId);
      add(LoadWishlist());
    });
  }
}
