import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/database/database.dart';
import '../data/database/reading_dao.dart';
import 'word_provider.dart';

final activeReadingSessionProvider = StreamProvider<ReadingSession?>(
  (ref) => ref.watch(databaseProvider).watchActiveSession(),
);
final readingHistoryProvider = StreamProvider.autoDispose<List<ReadingSession>>(
  (ref) => ref.watch(databaseProvider).watchSessionHistory(),
);
final readingSessionProvider = StreamProvider.autoDispose
    .family<ReadingSession?, int>(
      (ref, id) => ref.watch(databaseProvider).watchSession(id),
    );
final sessionEncountersProvider = StreamProvider.autoDispose
    .family<List<WordEncounter>, int>(
      (ref, id) => ref.watch(databaseProvider).watchSessionEncounters(id),
    );

/// Re-read after returning from another Android activity/Flutter engine.
void refreshReadingSessions(WidgetRef ref) {
  ref.invalidate(activeReadingSessionProvider);
  ref.invalidate(readingHistoryProvider);
  ref.invalidate(readingSessionProvider);
  ref.invalidate(sessionEncountersProvider);
  ref.invalidate(wordEncountersProvider);
}

final wordEncountersProvider = StreamProvider.autoDispose
    .family<List<EncounterSource>, String>(
      (ref, word) => ref.watch(databaseProvider).watchWordEncounters(word),
    );
