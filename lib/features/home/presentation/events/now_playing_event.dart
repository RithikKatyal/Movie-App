sealed class NowPlayingEvent {}

class LoadNowPlaying extends NowPlayingEvent {
  final int page;
  LoadNowPlaying({this.page=1});
}