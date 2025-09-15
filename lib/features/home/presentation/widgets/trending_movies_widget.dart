import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/widgets/movie_card.dart';
import 'package:movie_app/features/home/presentation/bloc/trending_bloc.dart';
import 'package:movie_app/features/home/presentation/states/trending_state.dart';
import 'package:movie_app/core/theme/text_style.dart';

class TrendingMoviesWidget extends StatelessWidget {
  const TrendingMoviesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final trendingBloc = BlocProvider.of<TrendingBloc>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(12.0),
          child: Text(
            "Trending",
            style: BricolageGrotesque.bold,
          ),
        ),
        SizedBox(
          height: 250,
          child: BlocBuilder<TrendingBloc, TrendingState>(
            bloc: trendingBloc,
            builder: (context, state) {
              if (state is TrendingLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is TrendingLoaded) {
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.movies.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: MovieCard(
                      title: state.movies[index].title,
                      posterUrl:
                      "https://image.tmdb.org/t/p/w500${state.movies[index].posterPath}",
                      movieId: state.movies[index].id,
                      movie: state.movies[index],
                      showRank: true,
                      index: index,
                    ),
                  ),
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ],
    );
  }
}
