import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/video_repository.dart';

class ToggleFavorite implements UseCase<bool, String> {
  const ToggleFavorite(this._repository);

  final VideoRepository _repository;

  /// [videoId] is the id of the video to add to or remove from favorites.
  @override
  Future<Either<Failure, bool>> call(String videoId) =>
      _repository.toggleFavorite(videoId);
}
