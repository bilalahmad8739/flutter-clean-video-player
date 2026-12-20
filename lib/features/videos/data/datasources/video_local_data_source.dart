import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/error/exceptions.dart';

abstract class VideoLocalDataSource {
  Future<Set<String>> getFavoriteIds();

  /// Returns true if the video is now a favorite.
  Future<bool> toggleFavorite(String videoId);
}

class VideoLocalDataSourceImpl implements VideoLocalDataSource {
  const VideoLocalDataSourceImpl(this._prefs);

  static const _favoritesKey = 'favorite_video_ids';

  final SharedPreferences _prefs;

  @override
  Future<Set<String>> getFavoriteIds() async {
    try {
      return (_prefs.getStringList(_favoritesKey) ?? const <String>[]).toSet();
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<bool> toggleFavorite(String videoId) async {
    try {
      final ids = await getFavoriteIds();
      final isNowFavorite = !ids.contains(videoId);
      if (isNowFavorite) {
        ids.add(videoId);
      } else {
        ids.remove(videoId);
      }
      await _prefs.setStringList(_favoritesKey, ids.toList());
      return isNowFavorite;
    } catch (e) {
      throw CacheException(e.toString());
    }
  }
}
