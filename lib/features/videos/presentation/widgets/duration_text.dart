import 'package:flutter/material.dart';

/// Shows a duration as m:ss or h:mm:ss.
class DurationText extends StatelessWidget {
  const DurationText(this.duration, {super.key, this.style});

  final Duration duration;
  final TextStyle? style;

  static String format(Duration d) {
    final hours = d.inHours;
    final minutes = d.inMinutes.remainder(60);
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (hours > 0) {
      return '$hours:${minutes.toString().padLeft(2, '0')}:$seconds';
    }
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) => Text(format(duration), style: style);
}
