import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/video.dart';
import '../../domain/repositories/video_repository.dart';
import '../datasources/video_local_data_source.dart';
import '../datasources/video_remote_data_source.dart';

/// Combines the remote catalog with locally saved favorites and
/// turns data-layer exceptions into domain [Failure]s.
class VideoRepositoryImpl implements VideoRepository {
  const VideoRepositoryImpl({
    required VideoRemoteDataSource remote,
    required VideoLocalDataSource local,
  })  : _remote = remote,
        _local = local;

  final VideoRemoteDataSource _remote;
  final VideoLocalDataSource _local;

  @override
  Future<Either<Failure, List<Video>>> getVideos() async {
    try {
      final videos = await _remote.fetchVideos();
      final favorites = await _local.getFavoriteIds();
      return Right(
        videos
            .map((v) => v.copyWith(isFavorite: favorites.contains(v.id)))
            .toList(),
      );
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Could not load videos.'));
    } on CacheException {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> toggleFavorite(String videoId) async {
    try {
      return Right(await _local.toggleFavorite(videoId));
    } on CacheException {
      return const Left(CacheFailure());
    }
  }
}
