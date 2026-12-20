part of 'video_list_bloc.dart';

sealed class VideoListEvent extends Equatable {
  const VideoListEvent();

  @override
  List<Object?> get props => [];
}

/// Load (or reload) the list of videos.
final class VideosRequested extends VideoListEvent {
  const VideosRequested();
}

final class FavoriteToggled extends VideoListEvent {
  const FavoriteToggled(this.videoId);

  final String videoId;

  @override
  List<Object?> get props => [videoId];
}

final class FavoritesFilterChanged extends VideoListEvent {
  const FavoritesFilterChanged({required this.showFavoritesOnly});

  final bool showFavoritesOnly;

  @override
  List<Object?> get props => [showFavoritesOnly];
}
