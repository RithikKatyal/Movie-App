import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/home/domain/use_cases/search_movies_use_case.dart';
import 'package:movie_app/features/home/presentation/events/search_event.dart';
import 'package:movie_app/features/home/presentation/states/search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchMoviesUseCase searchMoviesUseCase;
  Timer? _debounce;
  String _lastQuery = "";
  SearchBloc(this.searchMoviesUseCase) : super(SearchInitial()) {
    on<SearchTextChanged>(_onSearchTextChanged);
    on<PerformSearch>(_onPerformSearch);
  }

  Future<void> _onSearchTextChanged(
      SearchTextChanged event,
      Emitter<SearchState> emit,
      ) async {
    // Cancel previous debounce
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    // Wait 800ms, then trigger PerformSearch
    _debounce = Timer(const Duration(milliseconds: 800), () {
      if (event.query.isNotEmpty) {
        add(PerformSearch(event.query));
      }
    });
  }

  Future<void> _onPerformSearch(
      PerformSearch event,
      Emitter<SearchState> emit,
      ) async {
    emit(SearchLoading());
    try {
      final movies = await searchMoviesUseCase(event.query);
      emit(SearchLoaded(movies));
    } catch (e) {
      emit(SearchError(e.toString()));
    }
  }

  @override
  Future<void> close() async {
    _debounce?.cancel();
  }
}
