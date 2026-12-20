import 'package:equatable/equatable.dart';

/// Pure business object. No Flutter, JSON or package imports here.
class Video extends Equatable {
  const Video({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.duration,
    this.isFavorite = false,
  });

  final String id;
  final String title;
  final String description;
  final String videoUrl;
  final String thumbnailUrl;
  final Duration duration;
  final bool isFavorite;

  Video copyWith({bool? isFavorite}) => Video(
        id: id,
        title: title,
        description: description,
        videoUrl: videoUrl,
        thumbnailUrl: thumbnailUrl,
        duration: duration,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  @override
  List<Object?> get props =>
      [id, title, description, videoUrl, thumbnailUrl, duration, isFavorite];
}
