import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/video.dart';
import '../repositories/video_repository.dart';

class GetVideos implements UseCase<List<Video>, NoParams> {
  const GetVideos(this._repository);

  final VideoRepository _repository;

  @override
  Future<Either<Failure, List<Video>>> call(NoParams params) =>
      _repository.getVideos();
}
