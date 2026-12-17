import 'dart:io';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wordbucket/data/database/database.dart';
import 'package:wordbucket/data/database/reading_dao.dart';
import 'package:wordbucket/data/database/word_dao.dart';
import 'package:wordbucket/data/models/word_model.dart';

WordModel sample(String word) => WordModel(
  word: word,
  partOfSpeech: 'noun',
  definition: 'A meaning of $word.',
  savedAt: DateTime.now(),
);
void main() {
  test(
    'timestamps survive reopening, exclude pauses, and keep counting past the goal',
    () async {
      final directory = Directory.systemTemp.createTempSync(
        'wordbucket-reading-',
      );
      addTearDown(() => directory.deleteSync(recursive: true));
      final file = File('${directory.path}/reading.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      final start = DateTime.utc(2026, 12, 8, 12, 0, 0, 500);
      final id = await db.startReadingSession(
        title: '  A paperback  ',
        targetMinutes: 1,
        at: start,
      );
      await db.close();
      db = AppDatabase(NativeDatabase(file));
      addTearDown(() => db.close());
      var current = (await db.getActiveSession())!;
      expect(current.title, 'A paperback');
      expect(
        current.elapsedAt(start.add(const Duration(minutes: 3))),
        const Duration(minutes: 3),
      );
      await db.pauseReadingSession(
        id,
        at: start.add(const Duration(minutes: 3)),
      );
      await db.pauseReadingSession(
        id,
        at: start.add(const Duration(minutes: 5)),
      );
      current = (await db.getActiveSession())!;
      expect(
        current.elapsedAt(start.add(const Duration(minutes: 10))),
        const Duration(minutes: 3),
      );
      await db.resumeReadingSession(
        id,
        at: start.add(const Duration(minutes: 10)),
      );
      await db.resumeReadingSession(
        id,
        at: start.add(const Duration(minutes: 11)),
      );
      await db.finishReadingSession(
        id,
        at: start.add(const Duration(minutes: 12)),
      );
      await db.finishReadingSession(
        id,
        at: start.add(const Duration(minutes: 15)),
      );
      expect(await db.getActiveSession(), isNull);
      final finished = (await db.watchSession(id).first)!;
      expect(
        finished.elapsedAt(start.add(const Duration(days: 1))),
        const Duration(minutes: 5),
      );
      expect(
        finished.finishedAt!.millisecondsSinceEpoch ~/ 1000,
        start.add(const Duration(minutes: 12)).millisecondsSinceEpoch ~/ 1000,
      );
    },
  );

  test(
    'only one unfinished session is allowed, including a paused session',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final id = await db.startReadingSession(title: '', targetMinutes: 25);
      expect((await db.getActiveSession())!.title, 'Quiet reading');
      await db.pauseReadingSession(id);
      await expectLater(
        db.startReadingSession(title: 'Other', targetMinutes: 10),
        throwsStateError,
      );
      // The database index also protects separate engines from creating a second session.
      await expectLater(
        db.customStatement(
          "INSERT INTO reading_sessions (title, target_minutes, started_at) VALUES ('Other', 10, 1)",
        ),
        throwsA(isA<Exception>()),
      );
      await db.finishReadingSession(id);
      await db.startReadingSession(title: 'Next', targetMinutes: 10);
      expect(
        () => db.startReadingSession(title: '', targetMinutes: 0),
        throwsArgumentError,
      );
    },
  );

  test(
    'saving links encounters atomically, paused saves do not link, and deleting vocabulary keeps history',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      await db.saveWord(sample('before'));
      final id = await db.startReadingSession(
        title: 'Manga volume 1',
        targetMinutes: 25,
      );
      await db.saveWord(sample('resolve'));
      await db.saveWord(sample('resolve'));
      var encounters = await db.watchSessionEncounters(id).first;
      expect(encounters, hasLength(1));
      expect(encounters.single.word, 'resolve');
      expect(
        encounters.single.sentence,
        isNull,
        reason: 'A dictionary example is not an actual source sentence.',
      );
      expect(encounters.single.meaningId, isNotNull);
      await db.pauseReadingSession(id);
      await db.saveWord(sample('paused'));
      expect(await db.watchSessionEncounters(id).first, hasLength(1));
      expect(await db.getWord('paused'), isNotNull);
      await db.resumeReadingSession(id);
      await db.captureSessionEncounter(sample('before'));
      expect(await db.watchSessionEncounters(id).first, hasLength(2));
      await db.finishReadingSession(id);
      await db.saveWord(sample('after'));
      expect(await db.watchSessionEncounters(id).first, hasLength(2));
      final snapshot = await db.deleteWordWithSnapshot('resolve');
      encounters = await db.watchSessionEncounters(id).first;
      final kept = encounters.singleWhere((e) => e.word == 'resolve');
      expect(kept.definition, 'A meaning of resolve.');
      expect(kept.meaningId, isNull);
      final source = await db.watchWordEncounters('resolve').first;
      expect(source.single.session.title, 'Manga volume 1');
      await db.restoreDeletedWord(snapshot!);
      final restored = await db.watchSessionEncounters(id).first;
      expect(
        restored.singleWhere((e) => e.word == 'resolve').meaningId,
        isNotNull,
      );
      expect(restored, hasLength(2));
    },
  );

  test('failed encounter insert rolls back the vocabulary save', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await db.startReadingSession(title: 'Book', targetMinutes: 25);
    await db.customStatement(
      "CREATE TRIGGER reject_encounter BEFORE INSERT ON word_encounters BEGIN SELECT RAISE(ABORT, 'test failure'); END",
    );
    await expectLater(
      db.saveWord(sample('rollback')),
      throwsA(isA<Exception>()),
    );
    expect(await db.getWord('rollback'), isNull);
    expect(await db.getMeanings('rollback'), isEmpty);
  });

  test(
    'version 4 migration preserves words, meanings, and review history',
    () async {
      final directory = Directory.systemTemp.createTempSync(
        'wordbucket-migration-',
      );
      addTearDown(() => directory.deleteSync(recursive: true));
      final file = File('${directory.path}/legacy.sqlite');
      final old = AppDatabase(NativeDatabase(file));
      await old.saveWord(sample('resolve'));
      final meaning = (await old.getMeanings('resolve')).single;
      await old.recordMeaningReview(meaning, remembered: true);
      // Remove the v5 additions to reproduce the exact v4 table set on disk.
      await old.customStatement('DROP TABLE word_encounters');
      await old.customStatement('DROP TABLE reading_sessions');
      await old.customStatement('PRAGMA user_version = 4');
      await old.close();
      final migrated = AppDatabase(NativeDatabase(file));
      addTearDown(migrated.close);
      expect(
        (await migrated.getWord('resolve'))!.definition,
        'A meaning of resolve.',
      );
      expect((await migrated.getMeanings('resolve')).single.reviewCount, 1);
      expect((await migrated.getReviewHistory()).single.remembered, isTrue);
      expect(await migrated.getActiveSession(), isNull);
      await migrated.startReadingSession(
        title: 'First session',
        targetMinutes: 10,
      );
      expect((await migrated.getActiveSession())!.title, 'First session');
    },
  );
}
