import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'duration_text.dart';

/// Custom overlay: play/pause, ±10s seek, progress bar, speed and fullscreen.
/// Hides itself after 3 seconds of playback; tap the video to show it again.
class PlayerControls extends StatefulWidget {
  const PlayerControls({
    super.key,
    required this.controller,
    required this.isFullscreen,
    required this.onToggleFullscreen,
  });

  final VideoPlayerController controller;
  final bool isFullscreen;
  final VoidCallback onToggleFullscreen;

  @override
  State<PlayerControls> createState() => _PlayerControlsState();
}

class _PlayerControlsState extends State<PlayerControls> {
  static const _speeds = [0.5, 0.75, 1.0, 1.25, 1.5, 2.0];
  static const _seekStep = Duration(seconds: 10);

  bool _visible = true;
  Timer? _hideTimer;

  VideoPlayerController get _c => widget.controller;

  @override
  void initState() {
    super.initState();
    _c.addListener(_onTick);
    _scheduleHide();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _c.removeListener(_onTick);
    super.dispose();
  }

  void _onTick() {
    if (mounted) setState(() {});
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _c.value.isPlaying) setState(() => _visible = false);
    });
  }

  void _show() {
    setState(() => _visible = true);
    _scheduleHide();
  }

  void _togglePlay() {
    if (_c.value.isPlaying) {
      _c.pause();
    } else {
      if (_c.value.position >= _c.value.duration) {
        _c.seekTo(Duration.zero);
      }
      _c.play();
    }
    _show();
  }

  void _seekBy(Duration offset) {
    final target = _c.value.position + offset;
    final max = _c.value.duration;
    _c.seekTo(target < Duration.zero
        ? Duration.zero
        : (target > max ? max : target));
    _show();
  }

  @override
  Widget build(BuildContext context) {
    final value = _c.value;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _visible ? setState(() => _visible = false) : _show(),
      child: AnimatedOpacity(
        opacity: _visible ? 1 : 0,
        duration: const Duration(milliseconds: 250),
        child: IgnorePointer(
          ignoring: !_visible,
          child: Container(
            color: Colors.black38,
            child: Stack(
              children: [
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _RoundButton(
                        icon: Icons.replay_10,
                        tooltip: 'Back 10 seconds',
                        onPressed: () => _seekBy(-_seekStep),
                      ),
                      const SizedBox(width: 24),
                      value.isBuffering
                          ? const SizedBox(
                              width: 56,
                              height: 56,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                          : _RoundButton(
                              icon: value.isPlaying
                                  ? Icons.pause
                                  : Icons.play_arrow,
                              tooltip: value.isPlaying ? 'Pause' : 'Play',
                              size: 56,
                              onPressed: _togglePlay,
                            ),
                      const SizedBox(width: 24),
                      _RoundButton(
                        icon: Icons.forward_10,
                        tooltip: 'Forward 10 seconds',
                        onPressed: () => _seekBy(_seekStep),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _BottomBar(
                    controller: _c,
                    speeds: _speeds,
                    isFullscreen: widget.isFullscreen,
                    onToggleFullscreen: widget.onToggleFullscreen,
                    onInteraction: _show,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.controller,
    required this.speeds,
    required this.isFullscreen,
    required this.onToggleFullscreen,
    required this.onInteraction,
  });

  final VideoPlayerController controller;
  final List<double> speeds;
  final bool isFullscreen;
  final VoidCallback onToggleFullscreen;
  final VoidCallback onInteraction;

  @override
  Widget build(BuildContext context) {
    final value = controller.value;
    const white = TextStyle(color: Colors.white);

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 4, 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          VideoProgressIndicator(
            controller,
            allowScrubbing: true,
            padding: const EdgeInsets.symmetric(vertical: 8),
            colors: VideoProgressColors(
              playedColor: Theme.of(context).colorScheme.primary,
              bufferedColor: Colors.white38,
              backgroundColor: Colors.white12,
            ),
          ),
          Row(
            children: [
              DurationText(value.position, style: white),
              const Text(' / ', style: white),
              DurationText(value.duration, style: white),
              const Spacer(),
              PopupMenuButton<double>(
                tooltip: 'Playback speed',
                initialValue: value.playbackSpeed,
                onOpened: onInteraction,
                onSelected: (speed) {
                  controller.setPlaybackSpeed(speed);
                  onInteraction();
                },
                itemBuilder: (_) => [
                  for (final s in speeds)
                    PopupMenuItem(value: s, child: Text('${s}x')),
                ],
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text('${value.playbackSpeed}x', style: white),
                ),
              ),
              IconButton(
                tooltip: isFullscreen ? 'Exit fullscreen' : 'Fullscreen',
                color: Colors.white,
                icon: Icon(
                  isFullscreen ? Icons.fullscreen_exit : Icons.fullscreen,
                ),
                onPressed: onToggleFullscreen,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 40,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: tooltip,
        iconSize: size,
        color: Colors.white,
        icon: Icon(icon),
        onPressed: onPressed,
      );
}
