import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/review_group.dart';
import '../../providers/word_provider.dart';
import '../widgets/journal_widgets.dart';
import 'bucket_screen.dart';
import 'review_screen.dart';
import 'walkthrough_screen.dart';

class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({
    required this.onOpenBucket,
    required this.onOpenSettings,
    super.key,
  });
  final VoidCallback onOpenBucket;
  final VoidCallback onOpenSettings;
  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen>
    with WidgetsBindingObserver {
  int _featuredIndex = 0;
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
    if (state != AppLifecycleState.resumed) return;
    ref.invalidate(savedWordsProvider);
    ref.invalidate(savedMeaningsProvider);
    ref.invalidate(dueWordsProvider);
    ref.invalidate(reviewStatisticsProvider);
  }

  Future<void> _lookup([String? word]) async {
    final saved = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => BucketScreen(lookupOnly: true, initialWord: word),
      ),
    );
    if (!mounted || saved == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('“$saved” saved to your bucket.'),
        action: SnackBarAction(
          label: 'View bucket',
          onPressed: widget.onOpenBucket,
        ),
      ),
    );
  }

  Future<void> _review() async {
    try {
      final due = await ref.read(dueWordsProvider.future);
      if (!mounted) return;
      final groups = await buildReviewGroups(ref.read(databaseProvider), due);
      if (!mounted || groups.isEmpty) return;
      final message = await Navigator.of(context).push<String>(
        MaterialPageRoute(builder: (_) => ReviewScreen(groups: groups)),
      );
      if (!mounted) return;
      ref.invalidate(dueWordsProvider);
      ref.invalidate(savedMeaningsProvider);
      ref.invalidate(savedWordsProvider);
      ref.invalidate(reviewStatisticsProvider);
      if (message == null) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open your review. Please try again.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final words = ref.watch(savedWordsProvider);
    final saved = words.valueOrNull;
    final featured = saved == null || saved.isEmpty
        ? null
        : saved[_featuredIndex % saved.length];
    final due = ref.watch(dueWordsProvider);
    final now = DateTime.now();
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    JournalLabel('${now.day} ${months[now.month - 1]}'),
                    const SizedBox(height: 6),
                    Text('Today', style: theme.textTheme.headlineLarge),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'How to use Wordbucket',
                icon: const Icon(Icons.help_outline),
                onPressed: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(builder: (_) => const WalkthroughScreen()),
                ),
              ),
              IconButton(
                tooltip: 'Settings',
                onPressed: widget.onOpenSettings,
                icon: const Icon(Icons.tune_outlined),
              ),
            ],
          ),
          const SizedBox(height: 28),
          JournalPaper(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: JournalLabel('A little curiosity, collected'),
                    ),
                    Icon(Icons.bookmark, color: colors.primary, size: 32),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Every word opens\na little more.',
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                Text(
                  'Meet an unfamiliar word? Find its meaning, keep it close, then return to your reading.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 22),
                FilledButton.icon(
                  onPressed: _lookup,
                  icon: const Icon(Icons.search),
                  label: const Text('Look up a word'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 34),
          JournalLabel(
            featured == null ? 'A word to meet' : 'From your collection',
          ),
          const SizedBox(height: 12),
          Text(
            featured?.word ?? 'serendipity',
            style: theme.textTheme.displaySmall,
          ),
          const SizedBox(height: 8),
          Text(
            featured?.definition ??
                'The chance discovery of something wonderful.',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontFamily: 'Fraunces',
              fontSize: 20,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: () => _lookup(featured?.word ?? 'serendipity'),
                icon: Icon(
                  featured == null ? Icons.bookmark_add_outlined : Icons.search,
                ),
                label: Text(
                  featured == null ? 'Explore this word' : 'Explore meanings',
                ),
              ),
              if (saved != null && saved.length > 1)
                TextButton(
                  onPressed: () => setState(() => _featuredIndex++),
                  child: const Text('Another word'),
                ),
            ],
          ),
          const SizedBox(height: 22),
          const Divider(),
          const SizedBox(height: 14),
          due.when(
            loading: () => const Text('Gathering your review words…'),
            error: (_, _) => TextButton(
              onPressed: () => ref.invalidate(dueWordsProvider),
              child: const Text('Retry loading reviews'),
            ),
            data: (items) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  items.isEmpty
                      ? 'Room for your next discovery'
                      : '${items.length} ${items.length == 1 ? 'meaning is' : 'meanings are'} ready to revisit',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  items.isEmpty
                      ? 'Your saved words will be here when it is time to practise.'
                      : 'A quiet moment to see what stayed with you.',
                  style: TextStyle(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: items.isEmpty ? widget.onOpenBucket : _review,
                  child: Text(
                    items.isEmpty ? 'Open your bucket' : 'Review words',
                  ),
                ),
              ],
            ),
          ),
          if (words.hasError)
            TextButton(
              onPressed: () => ref.invalidate(savedWordsProvider),
              child: const Text('Retry loading your collection'),
            ),
        ],
      ),
    );
  }
}
