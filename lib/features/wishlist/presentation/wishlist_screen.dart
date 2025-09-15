import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/core/widgets/movie_card.dart';
import 'package:movie_app/features/wishlist/presentation/bloc/wishlist_bloc.dart';
import 'package:movie_app/features/wishlist/presentation/states/wishlist_state.dart';
import 'package:movie_app/features/wishlist/presentation/events/wishlist_event.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // 👉 total spacing = left padding + right padding + gap between 2 cards
    const horizontalPadding = 32; // 16 left + 16 right
    const gap = 16;
    final cardWidth = (screenWidth - horizontalPadding - gap) / 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Wishlist"),
      ),
      body: BlocBuilder<WishlistBloc, WishlistState>(
        builder: (context, state) {
          if (state is WishlistLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is WishlistError) {
            return Center(child: Text("Error: ${state.message}"));
          } else if (state is WishlistLoaded) {
            if (state.movies.isEmpty) {
              return const Center(child: Text("No movies in wishlist"));
            }
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,       // ✅ always 2 cards per row
                  crossAxisSpacing: 16,    // ✅ 16 gap between cards
                  mainAxisSpacing: 16,     // ✅ 16 gap between rows
                  childAspectRatio: 0.65,  // controls height
                ),
                itemCount: state.movies.length,
                itemBuilder: (context, index) {
                  final movie = state.movies[index];
                  return SizedBox(
                    width: cardWidth, // ✅ card width adjusted
                    child: MovieCard(
                      movie: movie,
                      title: movie.title,
                      posterUrl: movie.posterUrl,
                      movieId: movie.id,
                    ),
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}



