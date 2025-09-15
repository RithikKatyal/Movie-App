import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/home/domain/repository/movie_repository.dart';
import 'package:movie_app/features/home/domain/use_cases/get_trending_movies.dart';
import 'package:movie_app/features/home/presentation/events/trending_event.dart';
import 'package:movie_app/features/home/presentation/states/trending_state.dart';

class TrendingBloc extends Bloc<TrendingEvent, TrendingState> {
  final GetTrendingMovies getTrendingMovies;

  TrendingBloc(this.getTrendingMovies) : super(TrendingInitial()) {
    on<LoadTrending>((event, emit) async {
      emit(TrendingLoading());
      try {
        final movies = await getTrendingMovies();
        emit(TrendingLoaded(movies));
      } catch (e) {
        emit(TrendingError(e.toString()));
      }
    });
  }
}
