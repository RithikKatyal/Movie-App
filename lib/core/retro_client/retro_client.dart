import 'package:dio/dio.dart';
import 'package:movie_app/features/home/data/model/movie_response.dart';
import 'package:retrofit/http.dart';

part 'retro_client.g.dart';

@RestApi(baseUrl: "https://api.themoviedb.org/3")
abstract class RetroClient {
  factory RetroClient(Dio dio, {String baseUrl}) = _RetroClient;

  @GET("/trending/movie/day")
  Future<MovieResponse> getTrendingMovies(@Query("api_key") String apiKey);

  @GET("/movie/now_playing")
  Future<MovieResponse> getNowPlayingMovies(@Query("api_key") String apiKey,
      @Query("page") int page,);

  @GET("/search/movie")
  Future<MovieResponse> searchMovies(
      @Query("api_key") String apiKey,
      @Query("query") String query,
      );

  @GET("/movie/{movie_id}")
  Future<MovieData> getMovieDetail(
      @Path("movie_id") int movieId,
      @Query("api_key") String apiKey
      );

}
