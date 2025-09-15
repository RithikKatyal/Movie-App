import 'package:flutter/material.dart';
import 'package:movie_app/core/theme/text_style.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/home/presentation/pages/movie_detail_page.dart';
import 'package:movie_app/features/wishlist/presentation/bloc/wishlist_bloc.dart';
import 'package:movie_app/features/wishlist/presentation/events/wishlist_event.dart';
import 'package:movie_app/features/wishlist/presentation/states/wishlist_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';

class MovieCard extends StatelessWidget {
  final String title;
  final String posterUrl;
  final int movieId;
  final Movie movie;
  final bool showRank; // show rank or not
  final int? index;    // index in list, used only if showRank=true

  const MovieCard({
    super.key,
    required this.title,
    required this.posterUrl,
    required this.movieId,
    required this.movie,
    this.showRank = false,
    this.index,
  });

  @override
  Widget build(BuildContext context) {
    final double cardWidth = (MediaQuery.of(context).size.width - 48) / 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                context.push('/movieDetail/$movieId');
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: posterUrl,
                  width: cardWidth,
                  height: 180,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: cardWidth,
                    height: 180,
                    color: Colors.grey[300],
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: cardWidth,
                    height: 180,
                    color: Colors.grey[200],
                  ),
                ),
              ),
            ),

            // Wishlist Icon
            Positioned(
              top: 8,
              right: 8,
              child: BlocBuilder<WishlistBloc, WishlistState>(
                builder: (context, state) {
                  bool isWishlisted = false;
                  if (state is WishlistLoaded) {
                    isWishlisted = state.movies.any((m) => m.id == movieId);
                  }

                  return GestureDetector(
                    onTap: () {
                      if (isWishlisted) {
                        context.read<WishlistBloc>().add(RemoveFromWishlist(movieId));
                      } else {
                        context.read<WishlistBloc>().add(AddToWishlist(movie));
                      }
                    },
                    child: SvgPicture.asset(
                      isWishlisted
                          ? "assets/svg/filled_wishlist.svg"
                          : "assets/svg/WishList.svg",
                      height: 24,
                      color: Colors.red,
                    ),
                  );
                },
              ),
            ),

            // Rank (only if showRank = true)
            if (showRank && index != null)
              Positioned(
                bottom: 8,
                left: 8,
                child: Text(
                  "${(index??0) + 1}",
                  style: TextStyle(
                    fontSize: 48, // big number
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        offset: Offset(2, 2),
                        blurRadius: 4,
                        color: Colors.black.withOpacity(0.7), // outline effect
                      ),
                    ],
                  ),
                ),
              ),

          ],
        ),

        const SizedBox(height: 6),

        // Title
        SizedBox(
          width: cardWidth,
          child: Text(
            title,
            style: Satoshi.regular.copyWith(fontSize: 14),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),

        const SizedBox(height: 4),

        // Vote Average
        Text(
          "⭐ ${movie.voteAverage?.toStringAsFixed(1) ?? 'N/A'}",
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
