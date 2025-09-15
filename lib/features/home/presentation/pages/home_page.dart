import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movie_app/core/theme/text_style.dart';
import 'package:movie_app/core/widgets/movie_card.dart';
import 'package:movie_app/features/home/presentation/bloc/now_playing_bloc.dart';
import 'package:movie_app/features/home/presentation/bloc/trending_bloc.dart';
import 'package:movie_app/features/home/presentation/events/now_playing_event.dart';
import 'package:movie_app/features/home/presentation/events/trending_event.dart';
import 'package:movie_app/features/home/presentation/pages/movie_search_page.dart';
import 'package:movie_app/features/home/presentation/widgets/now_playing_widget.dart';
import 'package:movie_app/features/home/presentation/widgets/trending_movies_widget.dart';
import 'package:movie_app/features/wishlist/presentation/wishlist_screen.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late TrendingBloc trendingBloc;
  late NowPlayingBloc nowPlayingBloc;
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();

    trendingBloc = BlocProvider.of<TrendingBloc>(context);
    trendingBloc.add(LoadTrending());

    nowPlayingBloc = BlocProvider.of<NowPlayingBloc>(context);
    nowPlayingBloc.add(LoadNowPlaying(page: _currentPage));

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        _currentPage++;
        nowPlayingBloc.add(LoadNowPlaying(page: _currentPage));
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MovieSearchPage()),
              );
            },
          ),
          IconButton(
            icon: SvgPicture.asset(
              "assets/svg/WishList.svg",
              height: 22,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WishlistScreen()),
              );
            },
          ),
        ],
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          const SliverToBoxAdapter(child: TrendingMoviesWidget()),

           SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "Now Playing",
                style: BricolageGrotesque.bold,
              ),
            ),
          ),

          NowPlayingMoviesWidget(
            scrollController: _scrollController,
            currentPage: _currentPage,
          ),
        ],
      ),
    );
  }
}
