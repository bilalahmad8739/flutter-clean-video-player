import '../../../../core/error/exceptions.dart';
import '../models/video_model.dart';

abstract class VideoRemoteDataSource {
  /// Throws a [ServerException] when the videos can't be loaded.
  Future<List<VideoModel>> fetchVideos();
}

/// Uses Google's public sample videos as a stand-in for a real API.
/// Swap this class for an HTTP implementation without touching any other layer.
class VideoRemoteDataSourceImpl implements VideoRemoteDataSource {
  static const _base =
      'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample';

  static const List<Map<String, dynamic>> _catalog = [
    {
      'id': 'big_buck_bunny',
      'title': 'Big Buck Bunny',
      'description': 'A giant rabbit takes revenge on three bullying rodents.',
      'video_url': '$_base/BigBuckBunny.mp4',
      'thumbnail_url': '$_base/images/BigBuckBunny.jpg',
      'duration_seconds': 596,
    },
    {
      'id': 'elephants_dream',
      'title': 'Elephants Dream',
      'description': 'Two characters explore a strange, endless machine.',
      'video_url': '$_base/ElephantsDream.mp4',
      'thumbnail_url': '$_base/images/ElephantsDream.jpg',
      'duration_seconds': 653,
    },
    {
      'id': 'for_bigger_blazes',
      'title': 'For Bigger Blazes',
      'description': 'A short clip for testing quick playback.',
      'video_url': '$_base/ForBiggerBlazes.mp4',
      'thumbnail_url': '$_base/images/ForBiggerBlazes.jpg',
      'duration_seconds': 15,
    },
    {
      'id': 'sintel',
      'title': 'Sintel',
      'description': 'A girl searches the world for her lost baby dragon.',
      'video_url': '$_base/Sintel.mp4',
      'thumbnail_url': '$_base/images/Sintel.jpg',
      'duration_seconds': 888,
    },
    {
      'id': 'tears_of_steel',
      'title': 'Tears of Steel',
      'description': 'Scientists try to save the world in a sci-fi Amsterdam.',
      'video_url': '$_base/TearsOfSteel.mp4',
      'thumbnail_url': '$_base/images/TearsOfSteel.jpg',
      'duration_seconds': 734,
    },
  ];

  @override
  Future<List<VideoModel>> fetchVideos() async {
    try {
      // Simulate network latency.
      await Future<void>.delayed(const Duration(milliseconds: 600));
      return _catalog.map(VideoModel.fromJson).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
