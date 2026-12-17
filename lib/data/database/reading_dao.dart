import 'package:drift/drift.dart';
import '../models/word_model.dart';
import 'database.dart';

extension ReadingSessionTiming on ReadingSession {
  bool get isRunning => finishedAt == null && runningSinceMillis != null;
  bool get isPaused => finishedAt == null && runningSinceMillis == null;
  Duration elapsedAt(DateTime now) {
    final extra = isRunning
        ? now.millisecondsSinceEpoch - runningSinceMillis!
        : 0;
    return Duration(milliseconds: activeMillis + (extra < 0 ? 0 : extra));
  }
}

class EncounterSource {
  const EncounterSource(this.encounter, this.session);
  final WordEncounter encounter;
  final ReadingSession session;
}

extension ReadingDao on AppDatabase {
  Stream<ReadingSession?> watchActiveSession() => (select(
    readingSessions,
  )..where((row) => row.finishedAt.isNull())).watchSingleOrNull();

  Future<ReadingSession?> getActiveSession() => (select(
    readingSessions,
  )..where((row) => row.finishedAt.isNull())).getSingleOrNull();

  Stream<List<ReadingSession>> watchSessionHistory() =>
      (select(readingSessions)
            ..where((row) => row.finishedAt.isNotNull())
            ..orderBy([(row) => OrderingTerm.desc(row.finishedAt)]))
          .watch();

  Stream<ReadingSession?> watchSession(int id) => (select(
    readingSessions,
  )..where((row) => row.id.equals(id))).watchSingleOrNull();

  Stream<List<WordEncounter>> watchSessionEncounters(int id) =>
      (select(wordEncounters)
            ..where((row) => row.sessionId.equals(id))
            ..orderBy([(row) => OrderingTerm.desc(row.capturedAt)]))
          .watch();

  Stream<List<EncounterSource>> watchWordEncounters(String word) {
    final query =
        select(wordEncounters).join([
            innerJoin(
              readingSessions,
              readingSessions.id.equalsExp(wordEncounters.sessionId),
            ),
          ])
          ..where(wordEncounters.word.equals(word))
          ..orderBy([OrderingTerm.desc(wordEncounters.capturedAt)]);
    return query.watch().map(
      (rows) => rows
          .map(
            (row) => EncounterSource(
              row.readTable(wordEncounters),
              row.readTable(readingSessions),
            ),
          )
          .toList(),
    );
  }

  Future<int> startReadingSession({
    required String title,
    required int targetMinutes,
    DateTime? at,
  }) {
    if (targetMinutes < 1 || targetMinutes > 720) {
      throw ArgumentError.value(
        targetMinutes,
        'targetMinutes',
        'Choose 1 to 720 minutes.',
      );
    }
    final now = at ?? DateTime.now();
    return transaction(() async {
      if (await getActiveSession() != null) {
        throw StateError('A reading session is already open.');
      }
      return into(readingSessions).insert(
        ReadingSessionsCompanion.insert(
          title: title.trim().isEmpty ? 'Quiet reading' : title.trim(),
          targetMinutes: targetMinutes,
          startedAt: now,
          runningSinceMillis: Value(now.millisecondsSinceEpoch),
        ),
      );
    });
  }

  /// Idempotent transitions prevent double taps from double-counting time.
  Future<void> pauseReadingSession(
    int id, {
    DateTime? at,
  }) => transaction(() async {
    final row = await (select(
      readingSessions,
    )..where((row) => row.id.equals(id))).getSingle();
    if (!row.isRunning) return;
    await (update(readingSessions)..where((row) => row.id.equals(id))).write(
      ReadingSessionsCompanion(
        activeMillis: Value(row.elapsedAt(at ?? DateTime.now()).inMilliseconds),
        runningSinceMillis: const Value(null),
      ),
    );
  });

  Future<void> resumeReadingSession(int id, {DateTime? at}) => transaction(
    () async {
      final row = await (select(
        readingSessions,
      )..where((row) => row.id.equals(id))).getSingle();
      if (!row.isPaused) return;
      await (update(readingSessions)..where((row) => row.id.equals(id))).write(
        ReadingSessionsCompanion(
          runningSinceMillis: Value(
            (at ?? DateTime.now()).millisecondsSinceEpoch,
          ),
        ),
      );
    },
  );

  Future<void> finishReadingSession(int id, {DateTime? at}) => transaction(
    () async {
      final row = await (select(
        readingSessions,
      )..where((row) => row.id.equals(id))).getSingle();
      if (row.finishedAt != null) return;
      final now = at ?? DateTime.now();
      await (update(readingSessions)..where((row) => row.id.equals(id))).write(
        ReadingSessionsCompanion(
          activeMillis: Value(row.elapsedAt(now).inMilliseconds),
          runningSinceMillis: const Value(null),
          finishedAt: Value(now),
        ),
      );
    },
  );

  /// Reconnect retained history when a deleted meaning is restored or saved again.
  Future<void> reconnectSessionEncounters(
    String word,
    String definition,
  ) async {
    final meaning =
        await (select(savedMeanings)..where(
              (row) =>
                  row.word.equals(word) & row.definition.equals(definition),
            ))
            .getSingleOrNull();
    if (meaning == null) return;
    await (update(wordEncounters)..where(
          (row) =>
              row.meaningId.isNull() &
              row.word.equals(word) &
              row.definition.equals(definition),
        ))
        .write(WordEncountersCompanion(meaningId: Value(meaning.id)));
  }

  /// Capture only while running. Called in the same transaction as a new save.
  /// A repeated lookup without new context does not duplicate the same encounter.
  Future<bool> captureSessionEncounter(
    WordModel model, {
    int? meaningId,
    String? sentence,
    DateTime? at,
  }) => transaction(() async {
    final session = await getActiveSession();
    if (session == null || !session.isRunning) return false;
    final previous =
        await (select(wordEncounters)..where(
              (row) =>
                  row.sessionId.equals(session.id) &
                  row.word.equals(model.word) &
                  row.definition.equals(model.definition) &
                  (sentence == null
                      ? row.sentence.isNull()
                      : row.sentence.equals(sentence)),
            ))
            .get();
    if (previous.isNotEmpty) return true;
    final meaning =
        meaningId ??
        (await (select(savedMeanings)..where(
                  (row) =>
                      row.word.equals(model.word) &
                      row.definition.equals(model.definition),
                ))
                .getSingleOrNull())
            ?.id;
    await into(wordEncounters).insert(
      WordEncountersCompanion.insert(
        sessionId: session.id,
        meaningId: Value(meaning),
        word: model.word,
        phonetic: Value(model.phonetic),
        partOfSpeech: model.partOfSpeech,
        definition: model.definition,
        sentence: Value(sentence),
        capturedAt: at ?? DateTime.now(),
      ),
    );
    return true;
  });
}
