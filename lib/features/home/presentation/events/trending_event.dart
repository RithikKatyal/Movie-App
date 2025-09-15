import 'package:equatable/equatable.dart';

sealed class TrendingEvent extends Equatable {
  const TrendingEvent();

  @override
  List<Object?> get props => [];
}

class LoadTrending extends TrendingEvent {}
