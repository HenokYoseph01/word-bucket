import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/database/database.dart';
import '../../data/database/reading_dao.dart';
import '../../data/database/word_dao.dart';
import '../../data/models/review_group.dart';
import '../../providers/reading_provider.dart';
import '../../providers/word_provider.dart';
import '../widgets/journal_widgets.dart';
import '../widgets/session_clock.dart';
import 'bucket_screen.dart';
import 'review_screen.dart';
import 'walkthrough_screen.dart';

class ReadingSessionScreen extends ConsumerStatefulWidget {
  const ReadingSessionScreen({required this.sessionId, super.key});
  final int sessionId;
  @override
  ConsumerState<ReadingSessionScreen> createState() =>
      _ReadingSessionScreenState();
}

class _ReadingSessionScreenState extends ConsumerState<ReadingSessionScreen>
    with WidgetsBindingObserver {
  bool _busy = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) refreshReadingSessions(ref);
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not update this session. Please try again.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _review(List<WordEncounter> encounters) async {
    final database = ref.read(databaseProvider);
    final ids = encounters.map((row) => row.meaningId).whereType<int>().toSet();
    final meanings = (await Future.wait(
      ids.map(database.getMeaning),
    )).whereType<SavedMeaning>().toList();
    final groups = await buildReviewGroups(database, meanings);
    if (!mounted) return;
    if (groups.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'These meanings are no longer in your bucket. Your session history is still here.',
          ),
        ),
      );
      return;
    }
    await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => ReviewScreen(groups: groups)),
    );
    if (!mounted) return;
    ref.invalidate(dueWordsProvider);
    ref.invalidate(reviewStatisticsProvider);
  }

  @override
  Widget build(BuildContext context) {
    final sessionValue = ref.watch(readingSessionProvider(widget.sessionId));
    final encountersValue = ref.watch(
      sessionEncountersProvider(widget.sessionId),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(
          sessionValue.valueOrNull?.finishedAt != null
              ? 'Session complete'
              : 'Reading session',
        ),
      ),
      body: SafeArea(
        child: sessionValue.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => Center(
            child: TextButton(
              onPressed: () => refreshReadingSessions(ref),
              child: const Text('Retry loading session'),
            ),
          ),
          data: (session) {
            if (session == null) {
              return const Center(
                child: Text('This reading session could not be found.'),
              );
            }
            final finished = session.finishedAt != null;
            final encounters =
                encountersValue.valueOrNull ?? const <WordEncounter>[];
            final wordCount = encounters.map((row) => row.word).toSet().length;
            return CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.all(24),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        JournalLabel(
                          finished
                              ? 'A little reading, remembered'
                              : 'Read elsewhere',
                        ),
                        const SizedBox(height: 12),
                        Text(
                          session.title,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 24),
                        JournalPaper(child: SessionClock(session: session)),
                        const SizedBox(height: 24),
                        if (!finished) ...[
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              FilledButton.icon(
                                onPressed: _busy
                                    ? null
                                    : () => _run(
                                        () => session.isRunning
                                            ? ref
                                                  .read(databaseProvider)
                                                  .pauseReadingSession(
                                                    session.id,
                                                  )
                                            : ref
                                                  .read(databaseProvider)
                                                  .resumeReadingSession(
                                                    session.id,
                                                  ),
                                      ),
                                icon: Icon(
                                  session.isRunning
                                      ? Icons.pause
                                      : Icons.play_arrow,
                                ),
                                label: Text(
                                  session.isRunning ? 'Pause' : 'Resume',
                                ),
                              ),
                              OutlinedButton(
                                onPressed: _busy
                                    ? null
                                    : () => _run(
                                        () => ref
                                            .read(databaseProvider)
                                            .finishReadingSession(session.id),
                                      ),
                                child: const Text('Finish session'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Text(
                            session.isPaused
                                ? 'Paused. New saves still go to your bucket, but are not linked to this session until you resume.'
                                : 'Go back to your book or reading app. The timer continues until you pause or finish, even when Wordbucket is closed.',
                          ),
                          const SizedBox(height: 12),
                          TextButton.icon(
                            onPressed: () => Navigator.of(context).push<String>(
                              MaterialPageRoute(
                                builder: (_) =>
                                    const BucketScreen(lookupOnly: true),
                              ),
                            ),
                            icon: const Icon(Icons.search),
                            label: const Text('Look up a word'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push<void>(
                              MaterialPageRoute(
                                builder: (_) => const WalkthroughScreen(),
                              ),
                            ),
                            child: const Text(
                              'How to capture words while reading',
                            ),
                          ),
                        ] else ...[
                          const Text(
                            'Your words were saved as you collected them. This is your reading record.',
                          ),
                          if (encounters.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            OutlinedButton.icon(
                              onPressed: _busy
                                  ? null
                                  : () => _run(() => _review(encounters)),
                              icon: const Icon(Icons.replay),
                              label: const Text('Review these words'),
                            ),
                          ],
                        ],
                        const SizedBox(height: 28),
                        JournalLabel(
                          '$wordCount ${wordCount == 1 ? 'word' : 'words'} collected',
                        ),
                        const SizedBox(height: 6),
                        const Text('Tap a word to revisit its saved meaning.'),
                      ],
                    ),
                  ),
                ),
                encountersValue.when(
                  loading: () => const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text('Gathering your words…'),
                    ),
                  ),
                  error: (_, _) => SliverToBoxAdapter(
                    child: TextButton(
                      onPressed: () => ref.invalidate(
                        sessionEncountersProvider(widget.sessionId),
                      ),
                      child: const Text('Retry loading collected words'),
                    ),
                  ),
                  data: (items) => items.isEmpty
                      ? SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              finished
                                  ? 'No words were collected during this session.'
                                  : 'No words collected yet. Save a word while the timer is running to keep it with this session.',
                            ),
                          ),
                        )
                      : SliverPadding(
                          padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                          sliver: SliverList.builder(
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final encounter = items[index];
                              return Card(
                                child: ExpansionTile(
                                  title: Text(
                                    encounter.word,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  subtitle: Text(encounter.partOfSpeech),
                                  childrenPadding: const EdgeInsets.fromLTRB(
                                    16,
                                    0,
                                    16,
                                    20,
                                  ),
                                  expandedCrossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    if (encounter.phonetic != null)
                                      Text(
                                        encounter.phonetic!,
                                        style: const TextStyle(
                                          fontFamily: 'sans-serif',
                                        ),
                                      ),
                                    const SizedBox(height: 8),
                                    Text(encounter.definition),
                                    if (encounter.sentence != null) ...[
                                      const SizedBox(height: 12),
                                      Text('“${encounter.sentence}”'),
                                    ],
                                    if (encounter.meaningId == null) ...[
                                      const SizedBox(height: 12),
                                      const Text(
                                        'Removed from your bucket. This captured meaning is kept in your reading history.',
                                      ),
                                    ],
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
