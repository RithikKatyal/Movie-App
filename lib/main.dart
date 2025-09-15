import 'package:flutter/material.dart';
import 'package:movie_app/core/api/service_manager.dart';
import 'package:movie_app/core/db/app_database.dart';
import 'package:movie_app/core/db/database_provider.dart';
import 'package:movie_app/core/retro_client/retro_client.dart';
import 'package:movie_app/features/home/data/model/movie_detail_response.dart';
import 'package:movie_app/features/home/data/repository/movie_repository_impl.dart';
import 'package:movie_app/features/home/domain/use_cases/get_movie_detail.dart';
import 'package:movie_app/features/home/domain/use_cases/get_now_playing_movies.dart';
import 'package:movie_app/features/home/domain/use_cases/get_trending_movies.dart';
import 'package:movie_app/features/home/domain/use_cases/search_movies_use_case.dart';
import 'package:movie_app/features/home/presentation/bloc/moive_detail_bloc.dart';
import 'package:movie_app/features/home/presentation/bloc/now_playing_bloc.dart';
import 'package:movie_app/features/home/presentation/bloc/search_bloc.dart';
import 'package:movie_app/features/home/presentation/bloc/trending_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/home/presentation/pages/movie_detail_page.dart';
import 'package:movie_app/features/home/presentation/pages/movie_search_page.dart';
import 'package:movie_app/features/wishlist/data/repository/wishlist_repository_impl.dart';
import 'package:movie_app/features/wishlist/domain/use_cases/add_to_wishlist.dart';
import 'package:movie_app/features/wishlist/domain/use_cases/get_wishlist.dart';
import 'package:movie_app/features/wishlist/domain/use_cases/remove_from_wishlist.dart';
import 'package:movie_app/features/wishlist/presentation/bloc/wishlist_bloc.dart';
import 'package:movie_app/features/wishlist/presentation/events/wishlist_event.dart';
import 'package:movie_app/features/wishlist/presentation/wishlist_screen.dart';
import 'features/home/data/local/local_data_source.dart';
import 'features/home/data/remote/remote_data_source.dart';
import 'features/home/domain/repository/movie_repository.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/wishlist/domain/use_cases/is_in_wishlist.dart';
import 'package:go_router/go_router.dart';


void main() {
  ServiceManager.init(
    baseUrl: "", isDebug: true,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final _router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          name: 'home',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/search',
          name: 'search',
          builder: (context, state) => const MovieSearchPage(),
        ),
        GoRoute(
          path: '/wishlist',
          name: 'wishlist',
          builder: (context, state) => const WishlistScreen(),
        ),
        GoRoute(
          path: '/movieDetail/:id',
          builder: (context, state) {
            final id = int.parse(state.pathParameters['id']!);
            // get id from URL
            return MovieDetailPage(movieId: id);
          },
        ),
      ],
    );
   final dio =  ServiceManager.get().getDioClient();
   final repository = MovieRepositoryImpl(
     remote: RemoteDataSource(RetroClient(dio)),
     local: LocalDataSource(DatabaseProvider.instance),
   );
   final wishlistRepository = WishlistRepositoryImpl(
   DatabaseProvider.instance,
   );
    return MultiBlocProvider(
      providers: [
      BlocProvider(
        create: (context) => TrendingBloc(GetTrendingMovies(repository)),
      ),
      // Now playing movies bloc
      BlocProvider(
       create: (context) => NowPlayingBloc(GetNowPlayingMovies(repository)),
      ),
        BlocProvider(
          create: (context) => SearchBloc(SearchMoviesUseCase(repository)),
        ),
        BlocProvider(
          create: (context) => MovieDetailBloc(GetMovieDetail(repository)),
        ),
        BlocProvider(
            create: (context) => WishlistBloc(addToWishlist: AddToWishlistUseCase(wishlistRepository),removeFromWishlist:  RemoveFromWishlistUseCase(wishlistRepository), getWishlist: GetWishlist(wishlistRepository),isInWishlist: IsInWishlist(wishlistRepository))..add(LoadWishlist())
        ),
      ],
      // // Search bloc
      // BlocProvider(
      //   create: (context) => SearchMoviesBloc(),
      // ),
      child: MaterialApp.router(
        routerConfig: _router,
        title: 'Flutter Demo',
      ),
    );
  }
}


