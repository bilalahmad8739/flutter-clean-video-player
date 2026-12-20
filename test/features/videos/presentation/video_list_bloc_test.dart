import 'package:bloc_test/bloc_test.dart';
import 'package:clean_video_player/core/error/failures.dart';
import 'package:clean_video_player/core/usecase/usecase.dart';
import 'package:clean_video_player/features/videos/domain/entities/video.dart';
import 'package:clean_video_player/features/videos/domain/usecases/get_videos.dart';
import 'package:clean_video_player/features/videos/domain/usecases/toggle_favorite.dart';
import 'package:clean_video_player/features/videos/presentation/bloc/video_list_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetVideos extends Mock implements GetVideos {}

class MockToggleFavorite extends Mock implements ToggleFavorite {}

void main() {
  late MockGetVideos getVideos;
  late MockToggleFavorite toggleFavorite;

  const video = Video(
    id: '1',
    title: 'Test',
    description: '',
    videoUrl: 'https://example.com/v.mp4',
    thumbnailUrl: 'https://example.com/t.jpg',
    duration: Duration(seconds: 5),
  );

  setUpAll(() => registerFallbackValue(const NoParams()));

  setUp(() {
    getVideos = MockGetVideos();
    toggleFavorite = MockToggleFavorite();
  });

  VideoListBloc buildBloc() =>
      VideoListBloc(getVideos: getVideos, toggleFavorite: toggleFavorite);

  blocTest<VideoListBloc, VideoListState>(
    'emits loading then success when videos load',
    build: () {
      when(() => getVideos(any()))
          .thenAnswer((_) async => const Right([video]));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const VideosRequested()),
    expect: () => const [
      VideoListState(status: VideoListStatus.loading),
      VideoListState(status: VideoListStatus.success, videos: [video]),
    ],
  );

  blocTest<VideoListBloc, VideoListState>(
    'emits loading then failure when loading fails',
    build: () {
      when(() => getVideos(any()))
          .thenAnswer((_) async => const Left(ServerFailure('offline')));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const VideosRequested()),
    expect: () => const [
      VideoListState(status: VideoListStatus.loading),
      VideoListState(status: VideoListStatus.failure, errorMessage: 'offline'),
    ],
  );

  blocTest<VideoListBloc, VideoListState>(
    'marks a video as favorite when toggled',
    build: () {
      when(() => toggleFavorite('1')).thenAnswer((_) async => const Right(true));
      return buildBloc();
    },
    seed: () => const VideoListState(
      status: VideoListStatus.success,
      videos: [video],
    ),
    act: (bloc) => bloc.add(const FavoriteToggled('1')),
    expect: () => [
      VideoListState(
        status: VideoListStatus.success,
        videos: [video.copyWith(isFavorite: true)],
      ),
    ],
  );

  blocTest<VideoListBloc, VideoListState>(
    'shows only favorites when the filter is on',
    build: buildBloc,
    seed: () => VideoListState(
      status: VideoListStatus.success,
      videos: [video, video.copyWith(isFavorite: true)],
    ),
    act: (bloc) =>
        bloc.add(const FavoritesFilterChanged(showFavoritesOnly: true)),
    verify: (bloc) => expect(bloc.state.visibleVideos, hasLength(1)),
  );
}
