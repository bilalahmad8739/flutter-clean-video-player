import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/video.dart';
import '../../domain/usecases/get_videos.dart';
import '../../domain/usecases/toggle_favorite.dart';

part 'video_list_event.dart';
part 'video_list_state.dart';

class VideoListBloc extends Bloc<VideoListEvent, VideoListState> {
  VideoListBloc({
    required GetVideos getVideos,
    required ToggleFavorite toggleFavorite,
  })  : _getVideos = getVideos,
        _toggleFavorite = toggleFavorite,
        super(const VideoListState()) {
    on<VideosRequested>(_onVideosRequested);
    on<FavoriteToggled>(_onFavoriteToggled);
    on<FavoritesFilterChanged>(_onFilterChanged);
  }

  final GetVideos _getVideos;
  final ToggleFavorite _toggleFavorite;

  Future<void> _onVideosRequested(
    VideosRequested event,
    Emitter<VideoListState> emit,
  ) async {
    emit(state.copyWith(status: VideoListStatus.loading));
    final result = await _getVideos(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(
        status: VideoListStatus.failure,
        errorMessage: failure.message,
      )),
      (videos) => emit(state.copyWith(
        status: VideoListStatus.success,
        videos: videos,
      )),
    );
  }

  Future<void> _onFavoriteToggled(
    FavoriteToggled event,
    Emitter<VideoListState> emit,
  ) async {
    final result = await _toggleFavorite(event.videoId);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (isFavorite) => emit(state.copyWith(
        videos: [
          for (final v in state.videos)
            v.id == event.videoId ? v.copyWith(isFavorite: isFavorite) : v,
        ],
      )),
    );
  }

  void _onFilterChanged(
    FavoritesFilterChanged event,
    Emitter<VideoListState> emit,
  ) {
    emit(state.copyWith(showFavoritesOnly: event.showFavoritesOnly));
  }
}
