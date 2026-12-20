import 'package:clean_video_player/core/error/exceptions.dart';
import 'package:clean_video_player/core/error/failures.dart';
import 'package:clean_video_player/features/videos/data/datasources/video_local_data_source.dart';
import 'package:clean_video_player/features/videos/data/datasources/video_remote_data_source.dart';
import 'package:clean_video_player/features/videos/data/models/video_model.dart';
import 'package:clean_video_player/features/videos/data/repositories/video_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRemote extends Mock implements VideoRemoteDataSource {}

class MockLocal extends Mock implements VideoLocalDataSource {}

void main() {
  late MockRemote remote;
  late MockLocal local;
  late VideoRepositoryImpl repository;

  const model = VideoModel(
    id: 'a',
    title: 'A',
    description: '',
    videoUrl: 'https://example.com/a.mp4',
    thumbnailUrl: 'https://example.com/a.jpg',
    duration: Duration(seconds: 10),
  );

  setUp(() {
    remote = MockRemote();
    local = MockLocal();
    repository = VideoRepositoryImpl(remote: remote, local: local);
  });

  test('marks videos saved as favorites', () async {
    when(() => remote.fetchVideos()).thenAnswer((_) async => [model]);
    when(() => local.getFavoriteIds()).thenAnswer((_) async => {'a'});

    final result = await repository.getVideos();

    final videos = result.getOrElse(() => []);
    expect(videos.single.isFavorite, isTrue);
  });

  test('turns a ServerException into a ServerFailure', () async {
    when(() => remote.fetchVideos()).thenThrow(const ServerException('down'));

    final result = await repository.getVideos();

    expect(result.isLeft(), isTrue);
    result.fold(
      (failure) => expect(failure, isA<ServerFailure>()),
      (_) => fail('expected a failure'),
    );
  });

  test('turns a CacheException into a CacheFailure on toggle', () async {
    when(() => local.toggleFavorite('a')).thenThrow(const CacheException());

    final result = await repository.toggleFavorite('a');

    result.fold(
      (failure) => expect(failure, isA<CacheFailure>()),
      (_) => fail('expected a failure'),
    );
  });
}
