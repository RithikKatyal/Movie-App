import 'package:movie_app/core/retro_client/retro_client.dart';
import 'package:movie_app/features/home/data/model/movie_response.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';

class RemoteDataSource {
  final RetroClient client;

  RemoteDataSource(this.client);

  Future<List<Movie>> getTrending() async {
    final response = await client.getTrendingMovies("959ffa5aac8d5b14007b852d7272d2c7");
    final data = response;
    return data.results.map((movie) => movie.toDomain()).toList();
  }

  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await client.getNowPlayingMovies("959ffa5aac8d5b14007b852d7272d2c7",page);
    final data = response;
    return data.results.map((movie) => movie.toDomain()).toList();
  }

  Future<Movie> getMovieDetail(int id) async {
    final response = await client.getMovieDetail(id,"959ffa5aac8d5b14007b852d7272d2c7");
    final movie = response;
    return movie.toDomain();
  }

  Future<List<Movie>> searchMovies(String query) async {
    final response = await client.searchMovies("959ffa5aac8d5b14007b852d7272d2c7",query);
    final data = response;
    return data.results.map((movie) => movie.toDomain()).toList();
  }
}
