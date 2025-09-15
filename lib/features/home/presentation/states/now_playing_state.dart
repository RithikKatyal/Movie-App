import 'package:movie_app/features/home/data/model/movie_response.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';

sealed class NowPlayingState {}

class NowPlayingInitial extends NowPlayingState {}
class NowPlayingLoading extends NowPlayingState {}
class NowPlayingLoaded extends NowPlayingState {
  final List<Movie> movies;
  NowPlayingLoaded(this.movies);
}
class NowPlayingError extends NowPlayingState {
  final String message;
  NowPlayingError(this.message);
}
