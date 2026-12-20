import '../../domain/entities/video.dart';

/// Data-layer version of [Video] that knows how to read and write JSON.
class VideoModel extends Video {
  const VideoModel({
    required super.id,
    required super.title,
    required super.description,
    required super.videoUrl,
    required super.thumbnailUrl,
    required super.duration,
    super.isFavorite,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) => VideoModel(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String? ?? '',
        videoUrl: json['video_url'] as String,
        thumbnailUrl: json['thumbnail_url'] as String,
        duration: Duration(seconds: json['duration_seconds'] as int),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'video_url': videoUrl,
        'thumbnail_url': thumbnailUrl,
        'duration_seconds': duration.inSeconds,
      };
}
