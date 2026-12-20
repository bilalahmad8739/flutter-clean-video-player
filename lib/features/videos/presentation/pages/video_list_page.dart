import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/video_list_bloc.dart';
import '../widgets/video_card.dart';
import 'player_page.dart';

class VideoListPage extends StatelessWidget {
  const VideoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clean Video Player'),
        actions: [
          BlocSelector<VideoListBloc, VideoListState, bool>(
            selector: (state) => state.showFavoritesOnly,
            builder: (context, favoritesOnly) => IconButton(
              tooltip: favoritesOnly ? 'Show all videos' : 'Show favorites',
              icon: Icon(favoritesOnly ? Icons.favorite : Icons.favorite_border),
              onPressed: () => context.read<VideoListBloc>().add(
                    FavoritesFilterChanged(showFavoritesOnly: !favoritesOnly),
                  ),
            ),
          ),
        ],
      ),
      body: BlocConsumer<VideoListBloc, VideoListState>(
        listenWhen: (prev, curr) =>
            curr.status == VideoListStatus.success &&
            curr.errorMessage != null &&
            curr.errorMessage != prev.errorMessage,
        listener: (context, state) => ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(state.errorMessage!))),
        builder: (context, state) {
          switch (state.status) {
            case VideoListStatus.initial:
            case VideoListStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case VideoListStatus.failure:
              return _ErrorView(
                message: state.errorMessage ?? 'Something went wrong.',
                onRetry: () => context
                    .read<VideoListBloc>()
                    .add(const VideosRequested()),
              );
            case VideoListStatus.success:
              final videos = state.visibleVideos;
              if (videos.isEmpty) {
                return const Center(
                  child: Text('No favorites yet. Tap ♡ on a video to save it.'),
                );
              }
              return RefreshIndicator(
                onRefresh: () async => context
                    .read<VideoListBloc>()
                    .add(const VideosRequested()),
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: videos.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final video = videos[index];
                    return VideoCard(
                      video: video,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => PlayerPage(video: video),
                        ),
                      ),
                      onFavoriteTap: () => context
                          .read<VideoListBloc>()
                          .add(FavoriteToggled(video.id)),
                    );
                  },
                ),
              );
          }
        },
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
