import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/reading_provider.dart';
import '../screens/reading_session_screen.dart';
import 'journal_widgets.dart';

class WordEncounterHistory extends ConsumerWidget {
  const WordEncounterHistory({required this.word, super.key});
  final String word;
  @override
  Widget build(BuildContext context, WidgetRef ref) => ref
      .watch(wordEncountersProvider(word))
      .when(
        loading: () => const SizedBox.shrink(),
        error: (_, _) => TextButton(
          onPressed: () => ref.invalidate(wordEncountersProvider(word)),
          child: const Text('Retry loading encounters'),
        ),
        data: (sources) => sources.isEmpty
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const JournalLabel('Met while reading'),
                    for (final source in sources)
                      TextButton.icon(
                        onPressed: () => Navigator.of(context).push<void>(
                          MaterialPageRoute(
                            builder: (_) => ReadingSessionScreen(
                              sessionId: source.session.id,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.auto_stories_outlined, size: 18),
                        label: Text(
                          '${source.session.title} · ${source.encounter.capturedAt.toLocal().day}/${source.encounter.capturedAt.toLocal().month}',
                        ),
                      ),
                  ],
                ),
              ),
      );
}
