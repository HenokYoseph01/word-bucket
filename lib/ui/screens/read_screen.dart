import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/database/reading_dao.dart';
import '../../providers/reading_provider.dart';
import '../widgets/journal_widgets.dart';
import '../widgets/reading_session_card.dart';
import '../widgets/session_clock.dart';
import 'reading_session_screen.dart';
import 'settings_screen.dart';

class ReadScreen extends ConsumerStatefulWidget {
  const ReadScreen({super.key});
  @override
  ConsumerState<ReadScreen> createState() => _ReadScreenState();
}

class _ReadScreenState extends ConsumerState<ReadScreen>
    with WidgetsBindingObserver {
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

  @override
  Widget build(BuildContext context) {
    final history = ref.watch(readingHistoryProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Read'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
            icon: const Icon(Icons.tune_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            refreshReadingSessions(ref);
            await ref.read(readingHistoryProvider.future);
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(24, 16, 24, 28),
                sliver: SliverToBoxAdapter(child: ReadingSessionCard()),
              ),
              const SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                sliver: SliverToBoxAdapter(
                  child: JournalLabel('Your reading journal'),
                ),
              ),
              history.when(
                loading: () => const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Opening your journal…'),
                  ),
                ),
                error: (_, _) => SliverToBoxAdapter(
                  child: TextButton(
                    onPressed: () => ref.invalidate(readingHistoryProvider),
                    child: const Text('Retry loading history'),
                  ),
                ),
                data: (sessions) => sessions.isEmpty
                    ? const SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Text(
                            'Your completed sessions will gather here, together with the words you collected.',
                          ),
                        ),
                      )
                    : SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                        sliver: SliverList.builder(
                          itemCount: sessions.length,
                          itemBuilder: (context, index) {
                            final session = sessions[index];
                            final date = session.startedAt.toLocal();
                            return Card(
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 10,
                                ),
                                leading: const Icon(
                                  Icons.auto_stories_outlined,
                                ),
                                title: Text(session.title),
                                subtitle: Text(
                                  '${date.day}/${date.month}/${date.year} · ${formatReadingDuration(session.elapsedAt(DateTime.now()))} reading',
                                ),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => Navigator.of(context).push<void>(
                                  MaterialPageRoute(
                                    builder: (_) => ReadingSessionScreen(
                                      sessionId: session.id,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
