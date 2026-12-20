import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/video.dart';

/// Contract the domain layer depends on. The data layer implements it.
abstract class VideoRepository {
  Future<Either<Failure, List<Video>>> getVideos();

  /// Returns the new favorite state of the video.
  Future<Either<Failure, bool>> toggleFavorite(String videoId);
}
