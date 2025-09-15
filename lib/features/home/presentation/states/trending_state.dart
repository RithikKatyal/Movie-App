import 'package:equatable/equatable.dart';
import 'package:movie_app/features/home/data/model/movie_response.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';

sealed class TrendingState extends Equatable {
  const TrendingState();

  @override
  List<Object?> get props => [];
}

class TrendingInitial extends TrendingState {}

class TrendingLoading extends TrendingState {}

class TrendingLoaded extends TrendingState {
  final List<Movie> movies;
  const TrendingLoaded(this.movies);

  @override
  List<Object?> get props => [movies];
}

class TrendingError extends TrendingState {
  final String message;
  const TrendingError(this.message);

  @override
  List<Object?> get props => [message];
}
