import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/database/reading_dao.dart';
import '../../providers/reading_provider.dart';
import '../screens/session_setup_screen.dart';
import '../screens/reading_session_screen.dart';
import 'journal_widgets.dart';
import 'session_clock.dart';

class ReadingSessionCard extends ConsumerWidget {
  const ReadingSessionCard({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return ref
        .watch(activeReadingSessionProvider)
        .when(
          loading: () =>
              const JournalPaper(child: Text('Finding your reading place…')),
          error: (_, _) => JournalPaper(
            child: TextButton(
              onPressed: () => ref.invalidate(activeReadingSessionProvider),
              child: const Text('Retry loading your session'),
            ),
          ),
          data: (session) => JournalPaper(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: JournalLabel(
                        session == null
                            ? 'A little time for yourself'
                            : 'Pick up where you left off',
                      ),
                    ),
                    Icon(
                      Icons.bookmark,
                      color: theme.colorScheme.primary,
                      size: 30,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  session?.title ?? 'What are you reading today?',
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 14),
                if (session != null) ...[
                  SessionClock(session: session, compact: true),
                  const SizedBox(height: 10),
                  Text(
                    session.isPaused
                        ? 'Take your time. Your session is safely paused.'
                        : 'Your timer keeps going while you read elsewhere.',
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) =>
                            ReadingSessionScreen(sessionId: session.id),
                      ),
                    ),
                    icon: Icon(
                      session.isPaused
                          ? Icons.pause_circle_outline
                          : Icons.auto_stories_outlined,
                    ),
                    label: const Text('Open session'),
                  ),
                ] else ...[
                  const Text(
                    'Set a gentle goal for a book, manga, or another reading app. Keep the words you discover along the way.',
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) => const SessionSetupScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Read elsewhere'),
                  ),
                ],
              ],
            ),
          ),
        );
  }
}
