import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/videos/data/datasources/video_local_data_source.dart';
import '../../features/videos/data/datasources/video_remote_data_source.dart';
import '../../features/videos/data/repositories/video_repository_impl.dart';
import '../../features/videos/domain/repositories/video_repository.dart';
import '../../features/videos/domain/usecases/get_videos.dart';
import '../../features/videos/domain/usecases/toggle_favorite.dart';
import '../../features/videos/presentation/bloc/video_list_bloc.dart';

final sl = GetIt.instance;

/// Registers every dependency, from the outside (data) in.
Future<void> initDependencies() async {
  // External
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => prefs);

  // Data sources
  sl.registerLazySingleton<VideoRemoteDataSource>(
    () => VideoRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<VideoLocalDataSource>(
    () => VideoLocalDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<VideoRepository>(
    () => VideoRepositoryImpl(remote: sl(), local: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetVideos(sl()));
  sl.registerLazySingleton(() => ToggleFavorite(sl()));

  // Bloc: a new instance each time it is requested
  sl.registerFactory(
    () => VideoListBloc(getVideos: sl(), toggleFavorite: sl()),
  );
}
