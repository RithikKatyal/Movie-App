import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/theme/text_style.dart';
import 'package:movie_app/features/home/presentation/bloc/moive_detail_bloc.dart';
import 'package:movie_app/features/home/presentation/events/movie_detail_event.dart';
import 'package:movie_app/features/home/presentation/states/movie_detail_state.dart';
import 'package:cached_network_image/cached_network_image.dart';


class MovieDetailPage extends StatefulWidget {
  final int movieId;

  const MovieDetailPage({super.key, required this.movieId});

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  late MovieDetailBloc movieDetailBloc;

  @override
  void initState() {
    movieDetailBloc = BlocProvider.of<MovieDetailBloc>(context);
    movieDetailBloc.add(FetchMovieDetail(widget.movieId));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(title: const Text("Movie Detail")),
        body: BlocBuilder<MovieDetailBloc, MovieDetailState>(
          builder: (context, state) {
            if (state is MovieDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is MovieDetailLoaded) {
              final movie = state.movie;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image.network(
                    //   "https://image.tmdb.org/t/p/w500${movie.backdropPath}",
                    //   fit: BoxFit.cover,
                    // ),
                    CachedNetworkImage(
                      imageUrl:  "https://image.tmdb.org/t/p/w500${movie.backdropPath}",
                      fit: BoxFit.cover,
                      height: 250,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[300],
                        height: 250,
                        // placeholder while loading
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 250,
                        color: Colors.grey[200], // fallback if image fails
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(movie.title,
                            style: BricolageGrotesque.bold.copyWith(fontSize: 20),
                          ),
                          const SizedBox(height: 8),
                          Text(movie.tagline??'',),
                           //   style: Theme.of(context).textTheme.subtitle1),
                          const SizedBox(height: 8),
                          Text("⭐ ${movie.voteAverage}"),
                          const SizedBox(height: 16),
                          Text(movie.overview??'',
                           style: Satoshi.regular.copyWith(fontSize: 14),),
                          const SizedBox(height: 16),
                          RichText(
                            text: TextSpan(
                              children: [
                                 TextSpan(
                                  text: "Genres: ",
                                  style: BricolageGrotesque.regular.copyWith(fontSize: 14,color: Colors.black),
                                ),
                                TextSpan(
                                  text: movie.genres?.join(", ") ?? "N/A",
                                  style: Satoshi.regular.copyWith(fontSize: 14,color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          RichText(
                            text: TextSpan(
                              children: [
                                 TextSpan(
                                  text: "Runtime: ",
                                  style: BricolageGrotesque.regular.copyWith(fontSize: 14,color: Colors.black),
                                ),
                                TextSpan(
                                  text: "${movie.runtime ?? 0} min",
                                  style: Satoshi.regular.copyWith(fontSize: 14,color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          RichText(
                            text: TextSpan(
                              children: [
                                 TextSpan(
                                  text: "Release Date: ",
                                  style: BricolageGrotesque.regular.copyWith(fontSize: 14,color: Colors.black),
                                ),
                                TextSpan(
                                  text: movie.releaseDate ?? "N/A",
                                  style: Satoshi.regular.copyWith(fontSize: 14,color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            } else if (state is MovieDetailError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      );
  }
}
