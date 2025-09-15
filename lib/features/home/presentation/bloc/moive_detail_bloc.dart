import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/home/domain/use_cases/get_movie_detail.dart';
import 'package:movie_app/features/home/presentation/events/movie_detail_event.dart';
import 'package:movie_app/features/home/presentation/states/movie_detail_state.dart';

class MovieDetailBloc extends Bloc<MovieDetailEvent, MovieDetailState> {
  final GetMovieDetail getMovieDetail;

  MovieDetailBloc(this.getMovieDetail) : super(MovieDetailInitial()) {
    on<FetchMovieDetail>((event, emit) async {
      emit(MovieDetailLoading());
      try {
        final movie = await getMovieDetail(event.movieId);
        emit(MovieDetailLoaded(movie));
      } catch (e) {
        emit(MovieDetailError(e.toString()));
      }
    });
  }
}
