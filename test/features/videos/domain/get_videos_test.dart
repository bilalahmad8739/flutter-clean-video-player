import 'package:clean_video_player/core/error/failures.dart';
import 'package:clean_video_player/core/usecase/usecase.dart';
import 'package:clean_video_player/features/videos/domain/entities/video.dart';
import 'package:clean_video_player/features/videos/domain/repositories/video_repository.dart';
import 'package:clean_video_player/features/videos/domain/usecases/get_videos.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockVideoRepository extends Mock implements VideoRepository {}

void main() {
  late MockVideoRepository repository;
  late GetVideos getVideos;

  const videos = [
    Video(
      id: '1',
      title: 'Test video',
      description: 'desc',
      videoUrl: 'https://example.com/v.mp4',
      thumbnailUrl: 'https://example.com/t.jpg',
      duration: Duration(seconds: 30),
    ),
  ];

  setUp(() {
    repository = MockVideoRepository();
    getVideos = GetVideos(repository);
  });

  test('returns videos from the repository', () async {
    when(() => repository.getVideos())
        .thenAnswer((_) async => const Right(videos));

    final result = await getVideos(const NoParams());

    expect(result, const Right<Failure, List<Video>>(videos));
    verify(() => repository.getVideos()).called(1);
  });

  test('returns a failure when the repository fails', () async {
    when(() => repository.getVideos())
        .thenAnswer((_) async => const Left(ServerFailure()));

    final result = await getVideos(const NoParams());

    expect(result, const Left<Failure, List<Video>>(ServerFailure()));
  });
}
