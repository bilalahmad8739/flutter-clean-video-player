part of 'video_list_bloc.dart';

enum VideoListStatus { initial, loading, success, failure }

final class VideoListState extends Equatable {
  const VideoListState({
    this.status = VideoListStatus.initial,
    this.videos = const [],
    this.showFavoritesOnly = false,
    this.errorMessage,
  });

  final VideoListStatus status;
  final List<Video> videos;
  final bool showFavoritesOnly;
  final String? errorMessage;

  /// Videos the UI should show, after the favorites filter.
  List<Video> get visibleVideos => showFavoritesOnly
      ? videos.where((v) => v.isFavorite).toList()
      : videos;

  VideoListState copyWith({
    VideoListStatus? status,
    List<Video>? videos,
    bool? showFavoritesOnly,
    String? errorMessage,
  }) {
    return VideoListState(
      status: status ?? this.status,
      videos: videos ?? this.videos,
      showFavoritesOnly: showFavoritesOnly ?? this.showFavoritesOnly,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, videos, showFavoritesOnly, errorMessage];
}
