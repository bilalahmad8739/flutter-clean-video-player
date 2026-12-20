import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'features/videos/presentation/bloc/video_list_bloc.dart';
import 'features/videos/presentation/pages/video_list_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const CleanVideoPlayerApp());
}

class CleanVideoPlayerApp extends StatelessWidget {
  const CleanVideoPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clean Video Player',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      home: BlocProvider(
        create: (_) => sl<VideoListBloc>()..add(const VideosRequested()),
        child: const VideoListPage(),
      ),
    );
  }
}
