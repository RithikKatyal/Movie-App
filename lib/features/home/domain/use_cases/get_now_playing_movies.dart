import 'package:movie_app/features/home/data/model/movie_response.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/home/domain/repository/movie_repository.dart';

class GetNowPlayingMovies {
  final MovieRepository repository;

  GetNowPlayingMovies(this.repository);

  Future<List<Movie>> call(int page) async {
    return await repository.getNowPlayingMovies(page: page);
  }
}
