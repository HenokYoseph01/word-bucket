import 'dart:async';
import 'package:flutter/material.dart';
import '../../data/database/database.dart';
import '../../data/database/reading_dao.dart';

String formatReadingDuration(Duration elapsed) {
  final seconds = elapsed.inSeconds;
  final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
  final remainder = (seconds % 60).toString().padLeft(2, '0');
  if (elapsed.inHours == 0) return '$minutes:$remainder';
  return '${elapsed.inHours}:${((seconds ~/ 60) % 60).toString().padLeft(2, '0')}:$remainder';
}

/// A display refresh only. Session timing and persistence never depend on ticks.
class SessionClock extends StatefulWidget {
  const SessionClock({required this.session, this.compact = false, super.key});
  final ReadingSession session;
  final bool compact;
  @override
  State<SessionClock> createState() => _SessionClockState();
}

class _SessionClockState extends State<SessionClock>
    with WidgetsBindingObserver {
  Timer? _tick;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _restart();
  }

  @override
  void didUpdateWidget(SessionClock oldWidget) {
    super.didUpdateWidget(oldWidget);
    _restart();
  }

  void _restart() {
    _tick?.cancel();
    final state = WidgetsBinding.instance.lifecycleState;
    if (!widget.session.isRunning ||
        (state != null && state != AppLifecycleState.resumed)) {
      return;
    }
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && (ModalRoute.of(context)?.isCurrent ?? true)) {
        setState(() {});
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _restart();
    if (state == AppLifecycleState.resumed && mounted) setState(() {});
  }

  @override
  void dispose() {
    _tick?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = widget.session;
    final elapsed = session.elapsedAt(DateTime.now());
    final reached = elapsed.inSeconds >= session.targetMinutes * 60;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          formatReadingDuration(elapsed),
          style: widget.compact
              ? theme.textTheme.headlineSmall
              : theme.textTheme.displayLarge,
          semanticsLabel:
              '${elapsed.inHours} hours, ${elapsed.inMinutes % 60} minutes, ${elapsed.inSeconds % 60} seconds of reading',
        ),
        const SizedBox(height: 8),
        Text(
          session.finishedAt != null
              ? 'Reading time · ${session.targetMinutes} minute goal'
              : session.isPaused
              ? 'Paused · ${session.targetMinutes} minute goal'
              : reached
              ? 'Goal reached. Keep reading as long as you like.'
              : 'Reading · ${session.targetMinutes} minute goal',
          style: theme.textTheme.bodyMedium,
        ),
        if (!widget.compact) ...[
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: (elapsed.inSeconds / (session.targetMinutes * 60)).clamp(
              0.0,
              1.0,
            ),
            minHeight: 5,
            semanticsLabel: 'Reading goal progress',
          ),
        ],
      ],
    );
  }
}
