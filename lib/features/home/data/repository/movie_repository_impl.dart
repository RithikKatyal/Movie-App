import 'package:dio/dio.dart';
import 'package:movie_app/features/home/data/local/local_data_source.dart';
import 'package:movie_app/features/home/data/remote/remote_data_source.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/home/domain/repository/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  final RemoteDataSource remote;
  final LocalDataSource local;

  MovieRepositoryImpl({required this.remote, required this.local});

  @override
  Future<List<Movie>> getTrendingMovies() async {
    try {
      final movies = await remote.getTrending();
     await local.saveMovies(movies, "trending");
      return movies;
    } catch (_) {
      // fallback to local cache
      return await local.getMoviesByCategory("trending");
    }
  }

  @override
  Future<List<Movie>> getNowPlayingMovies({int page = 1}) async {
    try {
      final movies = await remote.getNowPlaying(page: page);
      await local.saveMovies(movies, "now_playing");
      return movies;
    } catch (_) {
      return await local.getMoviesByCategory("now_playing");
    }
  }

  @override
  Future<Movie> getMovieDetail(int id) async {
    try {
      final movie = await remote.getMovieDetail(id);
      await local.saveMovies([movie], "detail");
      return movie;
    } catch (_) {
      final cached = await local.getMovieById(id);
      if (cached != null) return cached;
      rethrow;
    }
  }

  @override
  Future<List<Movie>> searchMovies(String query) async {
    return await remote.searchMovies(query);
  }
}

