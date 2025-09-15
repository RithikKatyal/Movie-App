import 'package:movie_app/features/home/data/model/movie_detail_response.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/home/domain/repository/movie_repository.dart';

class GetMovieDetail {
  final MovieRepository repository;

  GetMovieDetail(this.repository);

  Future<Movie> call(int movieId) {
    return repository.getMovieDetail(movieId);
  }
}