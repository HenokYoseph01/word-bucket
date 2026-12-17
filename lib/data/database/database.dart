import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

@DataClassName('SavedWord')
class Words extends Table {
  TextColumn get word => text()();
  TextColumn get phonetic => text().nullable()();
  TextColumn get partOfSpeech => text()();
  TextColumn get definition => text()();
  TextColumn get exampleSentence => text().nullable()();
  DateTimeColumn get savedAt => dateTime()();
  IntColumn get reviewCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextReviewAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {word};
}

@DataClassName('ReviewAttempt')
class ReviewAttempts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get word => text()();
  DateTimeColumn get reviewedAt => dateTime()();
  BoolColumn get remembered => boolean()();
  IntColumn get reviewCount => integer()();
  IntColumn get meaningId => integer().nullable()();
}

@DataClassName('SavedMeaning')
class SavedMeanings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get word => text()();
  TextColumn get phonetic => text().nullable()();
  TextColumn get partOfSpeech => text()();
  TextColumn get definition => text()();
  TextColumn get exampleSentence => text().nullable()();
  DateTimeColumn get savedAt => dateTime()();
  IntColumn get reviewCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextReviewAt => dateTime().nullable()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {word, definition},
  ];
}

/// A running session is reconstructed from its persisted timestamp, not a timer.
@DataClassName('ReadingSession')
class ReadingSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  IntColumn get targetMinutes => integer()();
  DateTimeColumn get startedAt => dateTime()();
  IntColumn get runningSinceMillis => integer().nullable()();
  IntColumn get activeMillis => integer().withDefault(const Constant(0))();
  DateTimeColumn get finishedAt => dateTime().nullable()();

  @override
  List<String> get customConstraints => [
    'CHECK (target_minutes BETWEEN 1 AND 720)',
    'CHECK (active_millis >= 0)',
  ];
}

/// Keep the captured meaning even if the vocabulary entry is later removed.
@DataClassName('WordEncounter')
class WordEncounters extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sessionId => integer().references(ReadingSessions, #id)();
  IntColumn get meaningId => integer().nullable().references(
    SavedMeanings,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get word => text()();
  TextColumn get phonetic => text().nullable()();
  TextColumn get partOfSpeech => text()();
  TextColumn get definition => text()();
  TextColumn get sentence => text().nullable()();
  DateTimeColumn get capturedAt => dateTime()();
}

@DriftDatabase(
  tables: [
    Words,
    ReviewAttempts,
    SavedMeanings,
    ReadingSessions,
    WordEncounters,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'wordbucket',
              native: const DriftNativeOptions(shareAcrossIsolates: true),
            ),
      );

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (migrator) => transaction(() async {
        await migrator.createAll();
        await _createSessionIndexes();
      }),
      beforeOpen: (_) async => customStatement('PRAGMA foreign_keys = ON'),
      onUpgrade: (migrator, from, to) => transaction(() async {
        if (from < 5) {
          await migrator.createTable(readingSessions);
          await migrator.createTable(wordEncounters);
          await _createSessionIndexes();
        }
        if (from < 2) {
          await migrator.createTable(reviewAttempts);
        }
        if (from < 3) {
          await migrator.createTable(savedMeanings);
          await customStatement('''
            INSERT OR IGNORE INTO saved_meanings
              (word, phonetic, part_of_speech, definition, example_sentence, saved_at,
               review_count, next_review_at)
            SELECT word, phonetic, part_of_speech, definition, example_sentence, saved_at,
                   review_count, next_review_at
            FROM words
          ''');
        }
        if (from >= 3 && from < 4) {
          await migrator.addColumn(savedMeanings, savedMeanings.phonetic);
          await customStatement('''
            UPDATE saved_meanings
            SET phonetic = (
              SELECT words.phonetic FROM words
              WHERE words.word = saved_meanings.word
            )
          ''');
        }
        if (from >= 2 && from < 4) {
          await migrator.addColumn(reviewAttempts, reviewAttempts.meaningId);
        }
        if (from < 4) {
          await customStatement('''
            UPDATE review_attempts
            SET meaning_id = (
              SELECT sm.id
              FROM saved_meanings sm
              JOIN words w ON w.word = sm.word
              WHERE sm.word = review_attempts.word
              ORDER BY CASE WHEN sm.definition = w.definition THEN 0 ELSE 1 END,
                       sm.saved_at ASC
              LIMIT 1
            )
            WHERE meaning_id IS NULL
          ''');
        }
      }),
    );
  }

  Future<void> _createSessionIndexes() async {
    await customStatement(
      'CREATE UNIQUE INDEX one_open_reading_session ON reading_sessions ((1)) WHERE finished_at IS NULL',
    );
    await customStatement(
      'CREATE INDEX encounters_by_session ON word_encounters (session_id, captured_at)',
    );
    await customStatement(
      'CREATE INDEX encounters_by_word ON word_encounters (word, captured_at)',
    );
  }
}
