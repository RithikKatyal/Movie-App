import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:movie_app/features/home/presentation/bloc/search_bloc.dart';
import 'package:movie_app/features/home/presentation/events/search_event.dart';
import 'package:movie_app/features/home/presentation/pages/movie_detail_page.dart';
import 'package:movie_app/features/home/presentation/states/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MovieSearchPage extends StatelessWidget {
  const MovieSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Movies")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search for a movie...",
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.search),
              ),
              onChanged: (query) {
                context.read<SearchBloc>().add(SearchTextChanged(query));
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                if (state is SearchInitial) {
                  return const Center(child: Text("Start typing to search..."));
                } else if (state is SearchLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is SearchLoaded) {
                  if (state.movies.isEmpty) {
                    return const Center(child: Text("No results found"));
                  }
                  return ListView.builder(
                    itemCount: state.movies.length,
                    itemBuilder: (context, index) {
                      final movie = state.movies[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MovieDetailPage(movieId: state.movies[index].id),
                            ),
                          );
                          context.push('/movieDetail/${state.movies[index].id}');
                        },
                        child: ListTile(
                          leading: movie.posterPath != null
                              ? Image.network(
                            "https://image.tmdb.org/t/p/w92${movie.posterPath}",
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey,
                                width: 50,
                              );
                            },
                            width: 50,
                          )
                              : const Icon(Icons.movie),
                          title: Text(movie.title ?? ""),
                          subtitle: Text(movie.releaseDate ?? "No release date"),
                        ),
                      );
                    },
                  );
                } else if (state is SearchError) {
                  return Center(child: Text("Error: ${state.message}"));
                }
                return const SizedBox.shrink();
              },
            ),
          )
        ],
      ),
    );
  }
}
