import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/widgets/movie_card.dart';
import 'package:movie_app/features/home/presentation/bloc/now_playing_bloc.dart';
import 'package:movie_app/features/home/presentation/states/now_playing_state.dart';

class NowPlayingMoviesWidget extends StatelessWidget {
  final ScrollController scrollController;
  final int currentPage;

  const NowPlayingMoviesWidget({
    super.key,
    required this.scrollController,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    final nowPlayingBloc = BlocProvider.of<NowPlayingBloc>(context);

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      sliver: BlocBuilder<NowPlayingBloc, NowPlayingState>(
        bloc: nowPlayingBloc,
        builder: (context, state) {
          if (state is NowPlayingLoading) {
            return const SliverToBoxAdapter(
              child: Center(child: CircularProgressIndicator()),
            );
          } else if (state is NowPlayingLoaded) {
            return SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (context, index) => MovieCard(
                  title: state.movies[index].title,
                  posterUrl:
                  "https://image.tmdb.org/t/p/w500${state.movies[index].posterPath}",
                  movieId: state.movies[index].id,
                  movie: state.movies[index],
                ),
                childCount: state.movies.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.65,
              ),
            );
          }
          return const SliverToBoxAdapter(child: SizedBox());
        },
      ),
    );
  }
}
