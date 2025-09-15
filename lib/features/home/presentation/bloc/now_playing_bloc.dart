import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/home/domain/repository/movie_repository.dart';
import 'package:movie_app/features/home/domain/use_cases/get_now_playing_movies.dart';
import 'package:movie_app/features/home/presentation/events/now_playing_event.dart';
import 'package:movie_app/features/home/presentation/states/now_playing_state.dart';


class NowPlayingBloc extends Bloc<NowPlayingEvent, NowPlayingState> {
  final GetNowPlayingMovies getNowPlayingMovies;

  NowPlayingBloc(this.getNowPlayingMovies) : super(NowPlayingInitial()) {
    on<LoadNowPlaying>((event, emit) async {
      if(event.page == 1)
      emit(NowPlayingLoading());
      try {
        final currentState = state;
        final movies = await getNowPlayingMovies(event.page);
        if (currentState is NowPlayingLoaded && event.page > 1) {
          emit(NowPlayingLoaded([...currentState.movies, ...movies]));
        } else {

          emit(NowPlayingLoaded(movies));
        }
      } catch (e) {
        emit(NowPlayingError(e.toString()));
      }

    });
  }
}
