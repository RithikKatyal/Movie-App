import 'package:movie_app/features/home/data/model/movie_response.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/home/domain/repository/movie_repository.dart';

class SearchMoviesUseCase {
  final MovieRepository repository;
  SearchMoviesUseCase(this.repository);

  Future<List<Movie>> call(String query) {
    return repository.searchMovies(query);
  }
}