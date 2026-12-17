import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wordbucket/app.dart';
import 'package:wordbucket/core/theme.dart';
import 'package:wordbucket/data/database/database.dart';
import 'package:wordbucket/data/database/reading_dao.dart';
import 'package:wordbucket/data/database/word_dao.dart';
import 'package:wordbucket/data/models/word_model.dart';
import 'package:wordbucket/data/services/dictionary_service.dart';
import 'package:wordbucket/data/services/home_widget_service.dart';
import 'package:wordbucket/providers/theme_provider.dart';
import 'package:wordbucket/providers/word_provider.dart';
import 'package:wordbucket/ui/screens/read_screen.dart';
import 'package:wordbucket/ui/screens/session_setup_screen.dart';
import 'package:wordbucket/ui/screens/reading_session_screen.dart';

class _Dictionary extends DictionaryService {
  @override
  Future<WordModel> define(String word) async => WordModel(
    word: word,
    partOfSpeech: 'noun',
    definition: 'Firm determination.',
    savedAt: DateTime.now(),
  );
}

class _HomeWidget extends HomeWidgetService {
  @override
  Future<void> syncFromDatabase(
    AppDatabase database, {
    String? preferredWord,
  }) async {}
}

Future<void> flush(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 200));
    await tester.runAsync(
      () async => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
  }
  await tester.pump();
}

Future<void> cleanup(WidgetTester tester, AppDatabase db) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
  await tester.runAsync(db.close);
}

void main() {
  testWidgets(
    'start, pause, resume, finish, and reopen a session from reading history',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            theme: buildWordBucketTheme(),
            home: const ReadScreen(),
          ),
        ),
      );
      await flush(tester);
      await tester.tap(find.text('Read elsewhere'));
      await flush(tester);
      await tester.enterText(
        find.byType(TextFormField).first,
        'The Lantern Orchard',
      );
      await tester.tap(find.text('Custom'));
      await tester.pump();
      await tester.enterText(find.byType(TextFormField).last, '0');
      await tester.scrollUntilVisible(
        find.text('Start reading'),
        200,
        scrollable: find
            .descendant(
              of: find.byType(SessionSetupScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.tap(find.text('Start reading'));
      await tester.pump();
      expect(find.text('Enter 1 to 720 minutes.'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).last, '15');
      await tester.scrollUntilVisible(
        find.text('Start reading'),
        200,
        scrollable: find
            .descendant(
              of: find.byType(SessionSetupScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.tap(find.text('Start reading'));
      await flush(tester);
      expect(find.byType(ReadingSessionScreen), findsOneWidget);
      var session = await tester.runAsync(db.getActiveSession);
      expect(session!.targetMinutes, 15);
      expect(session.title, 'The Lantern Orchard');
      // Backgrounding the app must not pause a Read elsewhere session.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      session = await tester.runAsync(db.getActiveSession);
      expect(session!.isRunning, isTrue);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await flush(tester);
      await tester.tap(find.text('Pause'));
      await flush(tester);
      expect((await tester.runAsync(db.getActiveSession))!.isPaused, isTrue);
      await tester.tap(find.text('Resume'));
      await flush(tester);
      expect((await tester.runAsync(db.getActiveSession))!.isRunning, isTrue);
      await tester.tap(find.text('Finish session'));
      await flush(tester);
      expect(find.text('Session complete'), findsOneWidget);
      expect(await tester.runAsync(db.getActiveSession), isNull);
      await tester.pageBack();
      await flush(tester);
      await tester.ensureVisible(find.text('The Lantern Orchard'));
      await tester.tap(find.text('The Lantern Orchard'));
      await flush(tester);
      expect(find.text('Session complete'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await cleanup(tester, db);
    },
  );

  testWidgets(
    'an already-saved word can be captured through the Android overlay without duplication',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      late int id;
      await tester.runAsync(() async {
        await db.saveWord(
          WordModel(
            word: 'resolve',
            partOfSpeech: 'noun',
            definition: 'Firm determination.',
            savedAt: DateTime.now(),
          ),
        );
        id = await db.startReadingSession(title: 'Manga', targetMinutes: 25);
      });
      String? nativeSavedWord;
      const channel = MethodChannel('wordbucket/intent');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            if (call.method == 'getInitialWord') return 'resolve';
            if (call.method == 'finishBucketify') {
              nativeSavedWord = call.arguments as String?;
            }
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            dictionaryServiceProvider.overrideWithValue(_Dictionary()),
            homeWidgetServiceProvider.overrideWithValue(_HomeWidget()),
            themeModeProvider.overrideWith(
              (ref) =>
                  ThemeModeNotifier(initialMode: ThemeMode.light, load: false),
            ),
            themePaletteProvider.overrideWith(
              (ref) => ThemePaletteNotifier(load: false),
            ),
          ],
          child: const WordBucketApp(bucketifyMode: true),
        ),
      );
      await flush(tester);
      expect(find.text('Add to this session'), findsOneWidget);
      await tester.tap(find.text('Add to this session'));
      await flush(tester);
      expect(nativeSavedWord, 'resolve');
      final words = await tester.runAsync(db.getAllWords);
      final encounters = await tester.runAsync(
        () => db.watchSessionEncounters(id).first,
      );
      expect(words, hasLength(1));
      expect(encounters!.single.word, 'resolve');
      expect(tester.takeException(), isNull);
      await cleanup(tester, db);
    },
  );
}
